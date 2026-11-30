"""Validate a BOLT executable with the project oracle and recorded branch profiles."""
import argparse
import hashlib
import itertools
import json
import os
from pathlib import Path
import re
import shlex
import subprocess
import sys

HERE = Path(__file__).resolve().parent
BUILD = HERE.parent
PROJECT = BUILD.parent
REPO = PROJECT.parents[2]
ENV = {**os.environ, "LC_ALL": "C"}


def sha(path):
    with Path(path).open("rb") as f:
        return hashlib.file_digest(f, "sha256").hexdigest()


def run(cmd, *, log=None, data=None):
    proc = subprocess.run(cmd, input=data, capture_output=True, env=ENV)
    if log:
        log.write_bytes(b"# " + shlex.join(map(str, cmd)).encode() + b"\n" +
                        proc.stdout + proc.stderr)
    if proc.returncode:
        raise RuntimeError(f"{cmd} failed, exit={proc.returncode}: {proc.stderr[-1200:]!r}")
    return proc.stdout


def rewrites(bolt, original, profile, out, expected, symbol=None):
    paths = {"original": original}
    cmovs = {}
    out.mkdir(parents=True, exist_ok=True)
    for variant in ("off", "on"):
        dest = out / variant
        paths[variant] = dest
        args = [bolt, original, "-o", dest, "--data", profile, "--cmov-conversion",
                "--bolt-info=false", "--lite=0", "--thread-count=1", "--verify-cfg", "-v=2"]
        if variant == "on":
            args.append("--cmov-conversion-diamond")
        run(args, log=out / f"{variant}.log")
        if symbol:
            asm = run(["objdump", "-d", f"--disassemble={symbol}", dest],
                      log=out / f"{variant}.asm")
            cmovs[variant] = len(re.findall(rb"\bcmov[a-z]+\s+%", asm))
    if symbol and cmovs["on"] - cmovs["off"] != expected:
        raise ValueError(f"Unexpected CMOV count change in {symbol}: {cmovs}")
    counts = re.search(r"CMOVDiamond total: converted static (\d+)/(\d+)",
                       (out / "on.log").read_text())
    if not counts or int(counts[1]) != expected:
        raise ValueError(f"Unexpected diamond counts for {out}: {counts}")
    elf = {k: sha(path) for k, path in paths.items()}
    if expected == 0 and elf["off"] != elf["on"]:
        raise ValueError(f"Skipped program differs bytewise for {out}")
    return paths, {"elf_sha256": elf, "fdata_sha256": sha(profile),
                   "diamonds": {"converted": int(counts[1]), "candidates": int(counts[2])},
                   "cmov_in_symbol": cmovs}


def select_cases(bolt, out):
    data = BUILD / "experiment"
    original = data / "select.original"
    original_sha = json.loads((data / "summary.json").read_text())["input_sha256"]
    if sha(original) != original_sha:
        raise ValueError("Archived select binary differs from profile collection")
    results = {}
    for family, training in itertools.product(("scalar", "projection"), ("shuffled", "runs")):
        name = f"{family}-{training}"
        dest = out / name
        paths, info = rewrites(bolt, original, data / f"{name}.fdata", dest,
                                int(training == "shuffled"), f"select_{family}")
        info["checksums"] = {}
        for pattern, seed in itertools.product(("runs", "shuffled"), (271828183, 271828184)):
            checks = {variant: run([exe, family, pattern, str(seed), "2"]).decode().strip()
                      for variant, exe in paths.items()}
            if len(set(checks.values())) != 1:
                raise ValueError(f"Output mismatch: {name} {pattern} {seed} {checks}")
            info["checksums"][f"{pattern}-{seed}"] = checks
        results[name] = info
    return results


def cxxfilt(bolt, out):
    data = BUILD / "experiment-cxxfilt"
    summary = json.loads((data / "summary.json").read_text())
    original = data / "llvm-cxxfilt.original"
    test = data / "test.txt"
    if (sha(original) != summary["elf_sha256"]["original"] or
        sha(data / "train.fdata") != summary["profile_sha256"] or
        sha(test) != summary["corpus"]["test"]["sha256"]):
        raise ValueError("C++ symbol profile/input identity check failed")
    paths, info = rewrites(bolt, original, data / "train.fdata", out, 0)
    info["test"] = summary["corpus"]["test"]
    info["stdout_sha256"] = {}
    for name, exe in paths.items():
        text = run([exe], data=test.read_bytes())
        (out / f"{name}.stdout").write_bytes(text)
        info["stdout_sha256"][name] = hashlib.sha256(text).hexdigest()
        if info["stdout_sha256"][name] != summary["stdout_sha256"]["original"]:
            raise ValueError(f"Demangled output mismatch: {exe}")
    return info


def pngtest(bolt, out, photo_profile=False):
    if photo_profile:
        data = BUILD / "experiment-libpng-source/Og"
        photos = {}
        for text in (data.parent / "photo-sha256.txt").read_text().splitlines():
            value, name = text.split()
            path = Path(name)
            if path.stem in ("brick", "coins"):
                if sha(path) != value:
                    raise ValueError(f"Photo input changed: {path}")
                photos[path.stem] = path
        if set(photos) != {"brick", "coins"}:
            raise ValueError("Missing held-out photo")
        symbol = "png_setup_paeth_row"
    else:
        data = BUILD / "experiment-pngtest"
        photos = {image: REPO / "llvm/docs" / f"{image}.png"
                  for image in ("linpack-pc", "vplan-early-exit")}
        symbol = None
    original = data / "pngtest.original"
    checks = {file: value for value, file in
              (line.split() for line in (data / "hashes.txt").read_text().splitlines())}
    if sha(original) != checks["pngtest.original"]:
        raise ValueError("PNG profile input identity check failed")
    paths, info = rewrites(bolt, original, data / "train.fdata", out, int(photo_profile), symbol)
    if photo_profile:
        note = next(line for line in (out / "on.log").read_text().splitlines()
                    if "CMOVDiamond: png_setup_paeth_row/" in line and "converted static 1/1 " in line)
        info["converted_function"] = note
    info["held_out"] = {}
    for image, input_path in photos.items():
        digests = {"input_sha256": sha(input_path), "output_sha256": {}}
        for name, exe in paths.items():
            output = out / f"{image}.{name}.png"
            run([exe, input_path, output], log=out / f"{image}.{name}.log")
            digests["output_sha256"][name] = sha(output)
            if digests["output_sha256"][name] != sha(data / f"{image}.original.png"):
                raise ValueError(f"PNG bytes mismatch: {output}")
        info["held_out"][image] = digests
    return info


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--bolt", required=True, type=Path)
    parser.add_argument("--out", type=Path, default=HERE / "evidence")
    args = parser.parse_args()
    bolt, out = args.bolt.resolve(), args.out.resolve()
    out.mkdir(parents=True, exist_ok=True)
    result = {"bolt": str(bolt), "bolt_sha256": sha(bolt),
              "version": run([bolt, "--version"]).decode().strip(),
              "patch_sha256": sha(PROJECT / "cmov-diamond.patch")}
    run([sys.executable, PROJECT / "benchmark/verify_conditions.py", "--bolt", bolt,
         "--out", out / "conditions"], log=out / "conditions.log")
    result["conditions"] = json.loads((out / "conditions/summary.json").read_text())
    result["select"] = select_cases(bolt, out)
    result["cxxfilt"] = cxxfilt(bolt, out / "cxxfilt")
    result["pngtest"] = pngtest(bolt, out / "pngtest")
    result["libpng_Og"] = pngtest(bolt, out / "libpng-Og", photo_profile=True)
    (out / "summary.json").write_text(json.dumps(result, indent=2) + "\n")
    print(out / "summary.json")


if __name__ == "__main__":
    main()
