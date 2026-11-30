#!/usr/bin/env python3
"""Measure end-to-end PNG round trips on two held-out photographs."""
import argparse
import csv
import json
import os
from pathlib import Path
import re
import subprocess

from PIL import Image

from run import ENV, EVENTS, paired_summary, sha256


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--bolt", required=True, type=Path)
    parser.add_argument("--profiles", required=True, type=Path,
                        help="Og and O2 subdirectories produced by prepare_png.sh")
    parser.add_argument("--photos", required=True, type=Path)
    parser.add_argument("--out", required=True, type=Path)
    parser.add_argument("--cpu", type=int, required=True)
    parser.add_argument("--pairs", type=int, default=48)
    args = parser.parse_args()
    if args.cpu not in os.sched_getaffinity(0) or args.pairs < 4 or args.pairs % 4:
        parser.error("need an allowed CPU and a positive multiple of four pairs")
    out = args.out.resolve()
    out.mkdir(parents=True, exist_ok=False)
    inputs = [args.photos.resolve() / name for name in ("coins.png", "brick.png")]
    data = {"cpu": args.cpu, "pairs": args.pairs, "repetitions": 4,
            "photos": {p.name: sha256(p) for p in inputs}, "bolt_sha256": sha256(args.bolt),
            "bolt_version": subprocess.check_output([args.bolt, "--version"], text=True),
            "workloads": {}}
    for level in ("Og", "O2"):
        src = args.profiles.resolve() / level
        original, profile = src / "pngtest.original", src / "train.fdata"
        folder = out / level
        folder.mkdir()
        binaries = {"original": original}
        for name in ("off", "on"):
            program = folder / f"pngtest.{name}"
            command = [args.bolt, original, "-o", program, "--data", profile,
                       "--lite=0", "--cmov-conversion", "--verify-cfg", "--bolt-info=false",
                       "--thread-count=1", "-v=2"]
            if name == "on":
                command.append("--cmov-conversion-diamond")
            with (folder / f"{name}.log").open("wb") as log:
                subprocess.run(command, env=ENV, stdout=log, stderr=subprocess.STDOUT, check=True)
            binaries[name] = program
        log = (folder / "on.log").read_text()
        converted = int(level == "Og")
        if not re.search(rf"CMOVDiamond total: converted static {converted}/{converted}\b", log):
            raise ValueError(f"Unexpected conversion count at {level}")
        if converted and not re.search(r"CMOVDiamond: png_setup_paeth_row[^\n]*converted static 1/1", log):
            raise ValueError("Unexpected converted function")
        digests = {v: sha256(p) for v, p in binaries.items()}
        if (digests["off"] != digests["on"]) != bool(converted):
            raise ValueError(f"Unexpected ELF identity at {level}")
        expected = {}
        for photo in inputs:
            for v, binary in binaries.items():
                dest = folder / f"{photo.stem}.{v}.png"
                with (folder / f"{photo.stem}.{v}.log").open("wb") as log:
                    subprocess.run([binary, photo, dest], env=ENV, stdout=log,
                                   stderr=subprocess.STDOUT, check=True)
                if v == "original":
                    expected[photo] = sha256(dest)
                    with Image.open(photo) as before, Image.open(dest) as after:
                        if before.size != after.size or before.convert("RGBA").tobytes() != after.convert("RGBA").tobytes():
                            raise ValueError(f"Round trip changed pixel values for {photo}")
                elif sha256(dest) != expected[photo]:
                    raise ValueError(f"Output differs for {v} at {photo}")
        evidence = {"elf_sha256": digests, "profile_sha256": sha256(profile),
                    "output_sha256": {f.name: digest for f, digest in expected.items()},
                    "converted": converted}
        data["workloads"][level] = evidence
        if not converted:
            continue

        # pngtest -m rewrites pngout.png for every input. All variants share one
        # output directory. Check the last image after each measured process.
        def measure(program, photos):
            with (folder / "last-stat.txt").open("wb") as log:
                subprocess.run(["taskset", "-c", str(args.cpu), "perf", "stat", "-x,",
                                "-e", ",".join(EVENTS), "--", program, "-m", *(photos * 4)],
                               cwd=folder, env=ENV, stdout=subprocess.DEVNULL, stderr=log, check=True)
            metrics = {}
            for line in (folder / "last-stat.txt").read_text().splitlines():
                fields = line.split(",")
                if len(fields) < 5 or fields[2] not in EVENTS:
                    continue
                if float(fields[4]) < 95:
                    raise ValueError(f"Counter multiplexed: {line}")
                metrics[fields[2]] = int(fields[0])
            if set(metrics) != set(EVENTS) or sha256(folder / "pngout.png") != expected[photos[-1]]:
                raise ValueError("Incomplete counters or output mismatch")
            return metrics

        for name in ("off", "on"):
            measure(binaries[name], inputs)
        pairs = []
        with (out / "measurements.csv").open("w", newline="") as raw:
            writer = csv.writer(raw)
            writer.writerow(["pair", "position", "variant", "first_input", "last_png_sha256", *EVENTS])
            for i in range(args.pairs):
                pair = {}
                photos = inputs if (i // 2) % 2 == 0 else inputs[::-1]
                for pos, name in enumerate(("off", "on") if i % 2 == 0 else ("on", "off"), 1):
                    pair[name] = measure(binaries[name], photos)
                    writer.writerow([i, pos, name, photos[0].name, expected[photos[-1]],
                                     *(pair[name][e] for e in EVENTS)])
                pairs.append((pair["off"], pair["on"]))
            evidence["metrics"] = paired_summary(pairs)
    (out / "summary.json").write_text(json.dumps(data, indent=2) + "\n")
    print(json.dumps(data["workloads"]["Og"]["metrics"]["duration_time"]))


if __name__ == "__main__":
    main()
