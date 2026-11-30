#!/usr/bin/env python3
"""Check the diamond switch on LLVM's unmodified llvm-cxxfilt, using real symbols."""

import argparse
import json
import os
from pathlib import Path
import random
import re
import shlex
import subprocess

from run import ENV, sha256


def symbols(elf):
    names = subprocess.check_output(["nm", "--defined-only", "-j", elf])
    return {name for name in names.splitlines() if name.startswith(b"_Z")}


def prepare(build, out, cpu):
    subprocess.run(["ninja", "-C", build, "llvm-cxxfilt", "llc", "lld"], check=True)
    # Reuse the configured linker and libraries, adding relocations for BOLT.
    commands = subprocess.check_output(
        ["ninja", "-C", build, "-t", "commands", "llvm-cxxfilt"], text=True
    )
    link = shlex.split(commands.splitlines()[-1])
    if link[:2] != [":", "&&"] or link[-2:] != ["&&", ":"]:
        raise ValueError("Unexpected CMake Ninja link rule for llvm-cxxfilt")
    link = [arg.replace(r"\$ORIGIN", "$ORIGIN") for arg in link[2:-2]]
    link[link.index("-o") + 1] = str(out / "llvm-cxxfilt.original")
    link.append("-Wl,--emit-relocs")
    (out / "link.txt").write_text(shlex.join(link) + "\n")
    subprocess.run(link, cwd=build, check=True)

    available = sorted(symbols(build / "bin/llc"))
    test = set(random.Random(42).sample(available, min(20000, len(available))))
    train = symbols(build / "bin/lld") - test
    if not train or not test:
        raise ValueError("Missing C++ symbols in the LLVM corpus binaries")
    corpus = {}
    for name, pool, seed in [("train", train, 314159265), ("test", test, 271828183)]:
        contents = sorted(pool)
        random.Random(seed).shuffle(contents)
        path = out / f"{name}.txt"
        path.write_bytes(b"\n".join(contents) + b"\n")
        corpus[name] = {"lines": len(contents), "sha256": sha256(path)}
    (out / "corpus.json").write_text(json.dumps(corpus, indent=2) + "\n")
    training_input = (out / "train.txt").read_bytes()
    with (out / "record.log").open("wb") as log:
        proc = subprocess.Popen(
            ["taskset", "-c", str(cpu), "perf", "record", "--no-buildid-cache",
             "-e", "cycles:u", "-j", "any,u", "-c", "4099", "-o", out / "train.perf.data",
             "--", out / "llvm-cxxfilt.original"],
            stdin=subprocess.PIPE, stdout=subprocess.DEVNULL, stderr=log, env=ENV,
        )
        with proc, proc.stdin:
            for _ in range(32):
                proc.stdin.write(training_input)
        if proc.returncode:
            raise RuntimeError(f"perf record failed; see {out / 'record.log'}")
    with (out / "aggregate.log").open("wb") as log:
        subprocess.run(
            [build / "bin/perf2bolt", "-p", out / "train.perf.data",
             "-o", out / "train.fdata", out / "llvm-cxxfilt.original"],
            stdout=log, stderr=subprocess.STDOUT, env=ENV, check=True,
        )


def compare(build, out, previous):
    original = out / "llvm-cxxfilt.original"
    variants = {"original": original}
    stats = {}
    for name, tool in [("off", build / "bin/llvm-bolt"),
                       ("v1", previous), ("v2", build / "bin/llvm-bolt")]:
        path = out / f"llvm-cxxfilt.{name}"
        args = [tool, original, "-o", path, "--data", out / "train.fdata",
                "--cmov-conversion", "--bolt-info=false", "--lite=0",
                "--thread-count=1", "--verify-cfg", "-v=2"]
        if name != "off":
            args.append("--cmov-conversion-diamond")
        with (out / f"{name}.log").open("wb") as log:
            subprocess.run(args, stdout=log, stderr=subprocess.STDOUT, env=ENV, check=True)
        variants[name] = path
        if name != "off":
            log = (out / f"{name}.log").read_text(errors="replace")
            counts = re.search(r"CMOVDiamond total: converted static (\d+)/(\d+)", log)
            if counts is None:
                raise ValueError(f"Missing diamond statistics for {name}")
            stats[name] = {"converted": int(counts[1]), "candidates": int(counts[2])}
    output = {}
    for name, path in variants.items():
        with (out / "test.txt").open("rb") as inp, (out / f"{name}.stdout").open("wb") as dest:
            subprocess.run([path], stdin=inp, stdout=dest, check=True)
        output[name] = sha256(out / f"{name}.stdout")
    if len(set(output.values())) != 1:
        raise ValueError("Demangled output mismatch")
    result = {
        "corpus": json.loads((out / "corpus.json").read_text()), "train_repetitions": 32,
        "tool_sha256": {"v1": sha256(previous), "v2": sha256(build / "bin/llvm-bolt")},
        "elf_sha256": {name: sha256(path) for name, path in variants.items()},
        "stdout_sha256": output, "profile_sha256": sha256(out / "train.fdata"),
        "diamonds": stats,
    }
    for variant, counts in stats.items():
        if counts["converted"] == 0 and result["elf_sha256"][variant] != result["elf_sha256"]["off"]:
            raise ValueError(f"{variant} skipped all diamonds but produced different ELF bytes")
    (out / "summary.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("stage", choices=["prepare", "compare"])
    parser.add_argument("--build", required=True, type=Path)
    parser.add_argument("--out", required=True, type=Path)
    parser.add_argument("--cpu", type=int)
    parser.add_argument("--previous-bolt", type=Path)
    args = parser.parse_args()
    build, out = args.build.resolve(), args.out.resolve()
    if args.stage == "prepare":
        if args.cpu not in os.sched_getaffinity(0):
            parser.error("prepare requires an allowed --cpu")
        out.mkdir(parents=True, exist_ok=False)
        prepare(build, out, args.cpu)
    else:
        if not args.previous_bolt:
            parser.error("compare requires --previous-bolt")
        compare(build, out, args.previous_bolt.resolve())


if __name__ == "__main__":
    main()
