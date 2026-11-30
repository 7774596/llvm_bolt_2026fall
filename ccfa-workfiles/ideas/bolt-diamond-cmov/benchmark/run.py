#!/usr/bin/env python3
"""Measure the effect of BOLT's diamond CMOV conversion on x86-64."""

import argparse
import csv
import hashlib
import json
import os
from pathlib import Path
import random
import re
import statistics
import subprocess


HERE = Path(__file__).resolve().parent
EVENTS = ("duration_time", "cycles:u", "instructions:u", "branches:u", "branch-misses:u")
ENV = {**os.environ, "LC_ALL": "C"}
TRAIN_SEED = 314159265
TEST_SEED = 271828183
BOOTSTRAP_SEED = 20261128
SAMPLE_PERIOD = 4099
TRAIN_ROUND_MULTIPLIER = 4
WORKLOADS = ("scalar", "projection")


def run(args, *, output=None):
    result = subprocess.run(args, env=ENV, text=True, capture_output=True)
    if output is not None:
        output.write_text(result.stdout + result.stderr, encoding="utf-8")
    if result.returncode:
        raise RuntimeError(f"{args} exited {result.returncode}\n{result.stderr}")
    return result.stdout


def sha256(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def profile_and_rewrite(binary, mode, pattern, bolt_bin, out, cpu, rounds):
    prefix = out / f"{mode}-{pattern}"
    perf_data = prefix.with_suffix(".perf.data")
    profile = prefix.with_suffix(".fdata")
    run(
        [
            "taskset", "-c", cpu, "perf", "record", "--no-buildid-cache",
            "-e", "cycles:u", "-j", "any,u", "-c", str(SAMPLE_PERIOD), "-o", perf_data,
            "--", binary, mode, pattern, str(TRAIN_SEED), str(rounds),
        ],
        output=prefix.with_suffix(".record.log"),
    )
    run(
        [bolt_bin / "perf2bolt", "-p", perf_data, "-o", profile, binary],
        output=prefix.with_suffix(".aggregate.log"),
    )

    variants = {}
    digests = {}
    symbol = f"select_{mode}"
    for variant in ("base", "diamond"):
        executable = prefix.with_suffix(f".{variant}")
        options = ["--cmov-conversion", "--verify-cfg", "--lite=0", "--bolt-info=false", "-v=2"]
        if variant == "diamond":
            options.append("--cmov-conversion-diamond")
        log = run(
            [bolt_bin / "llvm-bolt", binary, "--data", profile,
             "-o", executable, *options],
            output=prefix.with_suffix(f".{variant}.rewrite.log"),
        )
        disassembly = run(
            [bolt_bin / "llvm-objdump", "-d", f"--disassemble-symbols={symbol}",
             executable],
            output=prefix.with_suffix(f".{variant}.asm"),
        )
        converted = variant == "diamond" and pattern == "shuffled"
        if bool(re.search(r"\bcmov[a-z]+\b", disassembly)) != converted:
            raise RuntimeError(f"Unexpected instruction sequence for {executable}")
        if variant == "diamond":
            expected = int(converted)
            stats = re.search(
                rf"CMOVDiamond: .*{symbol}.*, converted static {expected}/1 .* "
                r"with dynamic execution count \d+/(\d+) .*saving \d+/(\d+)",
                log,
            )
            if stats is None:
                raise RuntimeError(f"Unexpected diamond statistics for {executable}")
        variants[variant] = executable
        digests[variant] = sha256(executable)
    if pattern == "runs" and digests["base"] != digests["diamond"]:
        raise RuntimeError(f"Skipped workload has different ELF contents: {prefix}")
    count, misses = (int(value) for value in stats.groups())
    if count < 1000:
        raise RuntimeError(f"Insufficient profile for {prefix}: {count} combined edge count")
    return variants, digests, {"combined_edges": count, "observed_mispredictions": misses}


def measure(executable, mode, pattern, seed, rounds, cpu):
    result = subprocess.run(
        ["taskset", "-c", cpu, "perf", "stat", "-x,", "-e", ",".join(EVENTS),
         "--", executable, mode, pattern, str(seed), str(rounds)],
        env=ENV,
        text=True,
        capture_output=True,
        check=True,
    )
    metrics = {}
    for line in result.stderr.splitlines():
        columns = line.split(",")
        if len(columns) < 5 or columns[2] not in EVENTS:
            continue
        if float(columns[4]) < 95:
            raise RuntimeError(f"Counter time running below 95%: {line}")
        metrics[columns[2]] = int(columns[0])
    if set(metrics) != set(EVENTS):
        raise RuntimeError(f"Missing perf counters:\n{result.stderr}")
    return result.stdout.strip(), metrics


def paired_summary(pairs):
    result = {}
    for event in EVENTS:
        base, diamond = zip(*[(a[event], b[event]) for a, b in pairs])
        ratios = [b / a for a, b in zip(base, diamond)]
        bootstrap = random.Random(BOOTSTRAP_SEED)
        medians = sorted(
            statistics.median(bootstrap.choices(ratios, k=len(ratios)))
            for _ in range(5000)
        )
        result[event] = {
            "base_median": statistics.median(base),
            "diamond_median": statistics.median(diamond),
            "paired_change_pct": 100 * (statistics.median(ratios) - 1),
            "ci95_change_pct": [100 * (medians[i] - 1) for i in (125, 4874)],
        }
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--bolt-bin", type=Path, required=True)
    parser.add_argument("--out", type=Path, required=True)
    parser.add_argument("--cpu", type=int, required=True)
    parser.add_argument("--pairs", type=int, default=24)
    parser.add_argument("--rounds", type=int, default=128)
    args = parser.parse_args()
    if args.pairs < 2 or args.rounds < 1 or args.cpu not in os.sched_getaffinity(0):
        parser.error("need at least two pairs, a positive round count, and an allowed CPU")

    bolt_bin, out, cpu = args.bolt_bin.resolve(), args.out.resolve(), str(args.cpu)
    out.mkdir(parents=True, exist_ok=True)
    binary = out / "select.original"
    run(
        ["gcc", "-O2", "-Wall", "-Wextra", "-fno-pie", "-no-pie",
         "-Wl,--emit-relocs", HERE / "driver.c", HERE / "select.S", "-o", binary],
        output=out / "compile.log",
    )
    summary = {
        "bolt_version": run([bolt_bin / "llvm-bolt", "--version"]).strip(),
        "bolt_sha256": sha256(bolt_bin / "llvm-bolt"),
        "perf_version": run(["perf", "--version"]).strip(),
        "host": run(["uname", "-srm"]).strip(),
        "cpu_topology": run(["lscpu", "-p=CPU,CORE,SOCKET"]).splitlines(),
        "cpu": args.cpu,
        "pairs": args.pairs,
        "rounds": args.rounds,
        "train_rounds": args.rounds * TRAIN_ROUND_MULTIPLIER,
        "train_seed": TRAIN_SEED,
        "test_seed_first": TEST_SEED,
        "sample_period": SAMPLE_PERIOD,
        "input_sha256": sha256(binary),
        "comparisons": {},
    }

    profiled = {}
    for mode in WORKLOADS:
        for pattern in ("shuffled", "runs"):
            profiled[mode, pattern] = profile_and_rewrite(
                binary, mode, pattern, bolt_bin, out, cpu,
                args.rounds * TRAIN_ROUND_MULTIPLIER,
            )
            print(f"Verified rewrites for {mode} trained on {pattern}", flush=True)

    with (out / "measurements.csv").open("w", newline="", encoding="utf-8") as csv_file:
        writer = csv.writer(csv_file)
        writer.writerow(["workload", "training", "test", "pair", "order", "seed",
                         "variant", "checksum", *EVENTS])
        for mode in WORKLOADS:
            for training, test in (("shuffled", "shuffled"), ("runs", "runs"), ("shuffled", "runs")):
                variants, digests, training_stats = profiled[mode, training]
                pairs = []
                for variant in ("base", "diamond"):
                    measure(variants[variant], mode, test, TEST_SEED, args.rounds, cpu)
                for pair in range(args.pairs):
                    order = ("base", "diamond") if pair % 2 == 0 else ("diamond", "base")
                    seed = TEST_SEED + pair
                    measurements = {}
                    for position, variant in enumerate(order, 1):
                        checksum, metrics = measure(
                            variants[variant], mode, test, seed, args.rounds, cpu
                        )
                        measurements[variant] = (checksum, metrics)
                        writer.writerow([mode, training, test, pair, position, seed, variant,
                                         checksum, *[metrics[event] for event in EVENTS]])
                    (base_out, base), (diamond_out, diamond) = (
                        measurements["base"], measurements["diamond"]
                    )
                    if base_out != diamond_out:
                        raise RuntimeError(f"Output mismatch for {mode}/{training}/{test}, {seed}")
                    pairs.append((base, diamond))
                key = f"{mode}:{training}:{test}"
                summary["comparisons"][key] = {
                    "elf_sha256": digests,
                    "training_branch": training_stats,
                    "metrics": paired_summary(pairs),
                }
                csv_file.flush()
                print(f"Measured {key}", flush=True)

    (out / "summary.json").write_text(json.dumps(summary, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
