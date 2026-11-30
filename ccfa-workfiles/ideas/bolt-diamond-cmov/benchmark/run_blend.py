#!/usr/bin/env python3
"""Measure the diamond switch on pixel blending, optionally including revision one."""

import argparse
import csv
import itertools
import json
import os
from pathlib import Path
import random
import re
import shutil
import statistics
import subprocess
import time

from run import BOOTSTRAP_SEED, ENV, EVENTS, HERE, SAMPLE_PERIOD, TEST_SEED, TRAIN_SEED
from run import run, sha256


PROFILES = (("Og", "shuffled"), ("Og", "runs"), ("O2", "shuffled"))


def build(level, out):
    program = out / f"blend-{level}.original"
    run(["gcc", "-O2", "-Wall", "-Wextra", "-fno-pie", "-c", HERE / "blend_driver.c",
         "-o", out / "blend_driver.o"])
    run(["gcc", f"-{level}", "-Wall", "-Wextra", "-fno-pie", "-no-pie",
         "-Wl,--emit-relocs", out / "blend_driver.o", HERE / "blend.c", "-o", program])
    return program


def make_profile(args, program, level, pattern):
    prefix = f"{level}-{pattern}"
    fdata = args.out / f"{prefix}.fdata"
    metadata = args.out / f"{prefix}.profile.json"
    if args.profiles:
        source = args.profiles / fdata.name
        info = json.loads((args.profiles / metadata.name).read_text())
        if (info["elf_sha256"] != sha256(program) or info["profile_sha256"] != sha256(source)
                or info["level"] != level or info["pattern"] != pattern):
            raise RuntimeError(f"Profile does not match the input ELF or workload: {source}")
        shutil.copyfile(source, fdata)
    else:
        perf_data = args.out / f"{prefix}.perf.data"
        run(["taskset", "-c", str(args.cpu), "perf", "record", "--no-buildid-cache",
             "-e", "cycles:u", "-j", "any,u", "-c", str(SAMPLE_PERIOD), "-o", perf_data,
             "--", program, pattern, str(TRAIN_SEED), str(args.train_rounds)],
            output=args.out / f"{prefix}.record.log")
        run([args.tools / "perf2bolt", "-p", perf_data, "-o", fdata, program],
            output=args.out / f"{prefix}.aggregate.log")
        info = {
            "source": "perf cycles:u LBR any,u", "cpu": args.cpu,
            "cpu_model": cpu_model(), "kernel": os.uname().release,
            "seed": TRAIN_SEED, "rounds": args.train_rounds, "period": SAMPLE_PERIOD,
            "level": level, "pattern": pattern, "elf_sha256": sha256(program),
            "profile_sha256": sha256(fdata),
        }
    metadata.write_text(json.dumps(info, indent=2) + "\n")
    return fdata


def cpu_model():
    return next(line.split(":", 1)[1].strip() for line in
                Path("/proc/cpuinfo").read_text().splitlines() if line.startswith("model name"))


def rewrite(args, program, profile, level, pattern, tools_by_variant):
    executables = {}
    for variant, tool in tools_by_variant.items():
        binary = args.out / f"{level}-{pattern}.{variant}"
        options = ["--funcs=blend_pixel", "--cmov-conversion", "--verify-cfg", "--lite=0",
                   "--bolt-info=false", "-v=2"]
        if variant != "off":
            options.append("--cmov-conversion-diamond")
        log = run([tool, program, "--data", profile, "-o", binary, *options],
                  output=Path(f"{binary}.rewrite.log"))
        asm = run([args.tools / "llvm-objdump", "-d", "--disassemble-symbols=blend_pixel", binary],
                  output=Path(f"{binary}.asm"))
        converted = level == "Og" and pattern == "shuffled" and variant == "v2"
        # At -O2 GCC itself normally chooses CMOV. Cross-check the target symbol
        # as well as BOLT's pass stats, including this already-branchless case.
        if bool(re.search(r"\bcmov[a-z]+\b", asm)) != (converted or level == "O2"):
            raise RuntimeError(f"Unexpected instructions: {binary}.asm")
        if level == "Og" and variant == "v2":
            match = re.search(r"CMOVDiamond: [^\n]*blend_pixel[^\n]*converted static (\d+)/1"
                              r"[^\n]*dynamic execution count \d+/(\d+)[^\n]*saving \d+/(\d+)", log)
            if not match or int(match[1]) != int(converted) or int(match[2]) < 1000:
                raise RuntimeError(f"Profile too small or unexpected conversion: {binary}.rewrite.log")
        executables[variant] = binary
    if "v1" in executables and sha256(executables["off"]) != sha256(executables["v1"]):
        raise RuntimeError("The v1 negative control differs from the disabled baseline")
    if (level, pattern) != ("Og", "shuffled") and sha256(executables["off"]) != sha256(executables["v2"]):
        raise RuntimeError("Skipped conversion changed the ELF")
    return executables


def measure(args, program, pattern, seed):
    cmd = [program, pattern, str(seed), str(args.rounds)]
    pin = ["taskset", "-c", str(args.cpu)]
    if args.timer == "wall":
        start = time.perf_counter_ns()
        output = run([*pin, *cmd])
        return output.strip(), {"duration_time": time.perf_counter_ns() - start}
    result = subprocess.run([*pin, "perf", "stat", "-x,", "-e", ",".join(EVENTS), "--", *cmd],
                            env=ENV, text=True, capture_output=True, check=True)
    counters = {}
    for line in result.stderr.splitlines():
        fields = line.split(",")
        if len(fields) >= 5 and fields[2] in EVENTS:
            if float(fields[4]) < 95:
                raise RuntimeError(f"Counter multiplexing: {line}")
            counters[fields[2]] = int(fields[0])
    if counters.keys() != set(EVENTS):
        raise RuntimeError(f"Incomplete perf stat output: {result.stderr}")
    return result.stdout.strip(), counters


def summarize(blocks, base, new):
    result = {}
    for metric in blocks[0][base]:
        a = [b[base][metric] for b in blocks]
        b = [block[new][metric] for block in blocks]
        if min(a) == 0:
            result[metric] = {"base_median": statistics.median(a), "new_median": statistics.median(b),
                              "paired_change_pct": None, "ci95_change_pct": None}
            continue
        ratios = [100 * (y / x - 1) for x, y in zip(a, b)]
        rng = random.Random(BOOTSTRAP_SEED)
        estimates = sorted(statistics.median(rng.choices(ratios, k=len(ratios))) for _ in range(5000))
        result[metric] = {"base_median": statistics.median(a), "new_median": statistics.median(b),
                          "paired_change_pct": statistics.median(ratios),
                          "ci95_change_pct": [estimates[125], estimates[4874]]}
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--tools", type=Path, required=True, help="bin directory containing perf2bolt and llvm-objdump")
    parser.add_argument("--v1", type=Path, help="also compare the first revision built on the same baseline")
    parser.add_argument("--v2", type=Path, help="new llvm-bolt")
    parser.add_argument("--out", type=Path, required=True, help="new output directory")
    parser.add_argument("--cpu", type=int, required=True)
    parser.add_argument("--blocks", type=int, default=18, help="matched rounds, balanced over all variant orders")
    parser.add_argument("--rounds", type=int, default=64)
    parser.add_argument("--train-rounds", type=int, default=1024)
    parser.add_argument("--profiles", type=Path, help="reuse measured profiles bound to exact input ELF hashes")
    parser.add_argument("--profiles-only", action="store_true")
    parser.add_argument("--timer", choices=("perf", "wall"), default="perf",
                        help="wall uses monotonic elapsed time including taskset launch, without PMU counters")
    args = parser.parse_args()
    tools_by_variant = {"off": args.v2}
    if args.v1:
        tools_by_variant["v1"] = args.v1
    tools_by_variant["v2"] = args.v2
    orders = list(itertools.permutations(tools_by_variant))
    if (args.cpu not in os.sched_getaffinity(0) or min(args.rounds, args.train_rounds) < 1
            or args.blocks < len(orders) or args.blocks % len(orders)):
        parser.error(f"need an allowed CPU, positive round counts and a multiple of {len(orders)} blocks")
    if not args.profiles_only and not args.v2:
        parser.error("--v2 is required for a comparison")
    args.out = args.out.resolve()
    args.out.mkdir(parents=True, exist_ok=False)
    programs = {level: build(level, args.out) for level in ("Og", "O2")}
    profiles = {(level, pattern): make_profile(args, programs[level], level, pattern)
                for level, pattern in PROFILES}
    if args.profiles_only:
        return

    summary = {
        "gcc": run(["gcc", "--version"]).splitlines()[0], "kernel": os.uname().release,
        "cpu": args.cpu, "cpu_model": cpu_model(), "rounds": args.rounds, "blocks": args.blocks,
        "variants": {name: sha256(path) for name, path in tools_by_variant.items()},
        "input_sha256": {level: sha256(program) for level, program in programs.items()},
        "timer": args.timer, "comparisons": {},
    }
    events = EVENTS if args.timer == "perf" else ("duration_time",)
    with (args.out / "measurements.csv").open("w", newline="") as fh:
        writer = csv.writer(fh)
        writer.writerow(["level", "training", "test", "block", "order", "seed", "variant", "checksum", *events])
        for (level, pattern), profile in profiles.items():
            executables = rewrite(args, programs[level], profile, level, pattern, tools_by_variant)
            for test in (("shuffled", "runs") if (level, pattern) == ("Og", "shuffled") else (pattern,)):
                blocks = []
                for program in executables.values():
                    measure(args, program, test, TEST_SEED - 1)
                for block in range(args.blocks):
                    seed = TEST_SEED + block
                    samples = {}
                    checksums = set()
                    for position, variant in enumerate(orders[block % len(orders)], 1):
                        output, counters = measure(args, executables[variant], test, seed)
                        checksums.add(output)
                        samples[variant] = counters
                        writer.writerow([level, pattern, test, block, position, seed, variant, output,
                                         *(counters[key] for key in events)])
                    if len(checksums) != 1:
                        raise RuntimeError(f"Output mismatch at seed {seed}: {checksums}")
                    blocks.append(samples)
                comparison = {f"{new}_vs_{base}": summarize(blocks, base, new)
                              for base, new in itertools.combinations(tools_by_variant, 2)}
                comparison["elf_sha256"] = {v: sha256(p) for v, p in executables.items()}
                summary["comparisons"][f"{level}:{pattern}:{test}"] = comparison
                print(f"Measured {level} / {pattern} / {test}", flush=True)
                fh.flush()
    (args.out / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")


if __name__ == "__main__":
    main()
