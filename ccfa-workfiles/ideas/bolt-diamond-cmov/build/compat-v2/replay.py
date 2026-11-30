"""Replay the original four recorded profiles and compare complete ELF SHA-256."""
import csv
import hashlib
import json
from pathlib import Path
import shlex
import subprocess

out = Path(__file__).resolve().parent
experiment = out.parent / "experiment"
bolt = out.parent / "llvm-x86/bin/llvm-bolt"
summary = json.loads((experiment / "summary.json").read_text())

def digest(path):
    with path.open("rb") as f:
        return hashlib.file_digest(f, "sha256").hexdigest()

source = experiment / "select.original"
assert digest(source) == summary["input_sha256"]
with (out / "checks.csv").open("w", newline="") as stream:
    rows = csv.writer(stream)
    rows.writerow(["mode", "profile", "variant", "fdata_sha256",
                   "v1_recorded_sha256", "v1_current_file_sha256", "v2_sha256", "identical"])
    for mode in ("scalar", "projection"):
        for pattern in ("shuffled", "runs"):
            name = f"{mode}-{pattern}"
            fdata = experiment / f"{name}.fdata"
            history = summary["comparisons"][f"{mode}:{pattern}:{pattern}"]["elf_sha256"]
            for variant in ("base", "diamond"):
                file = f"{name}.{variant}"
                args = [bolt, source, "--data", fdata, "-o", out/file, "--cmov-conversion",
                        "--verify-cfg", "--lite=0", "--bolt-info=false", "-v=2"]
                if variant == "diamond":
                    args.append("--cmov-conversion-diamond")
                with (out / f"{file}.log").open("w") as log:
                    log.write(f"# BOLT SHA-256 {digest(bolt)}\n")
                    log.write(f"# {shlex.join(map(str,args))}\n")
                    log.flush()
                    subprocess.run(args, stdout=log, stderr=subprocess.STDOUT, check=True)
                previous, current = digest(experiment / file), digest(out / file)
                same = history[variant] == previous == current
                rows.writerow([mode, pattern, variant, digest(fdata), history[variant], previous, current, same])
                print(file, current, same)
                if not same:
                    raise ValueError(f"ELF mismatch: {file}")
