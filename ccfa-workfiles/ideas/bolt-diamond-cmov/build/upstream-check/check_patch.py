"""Dry-run the project patch against the affected paths of the pinned main."""
import hashlib
from pathlib import Path
import shutil
import subprocess
import tempfile
from urllib.error import HTTPError
from urllib.request import urlopen

root = Path(__file__).resolve().parent
sha = "8967b2cf0f306f1cbcc6fe22223fd40447972fc3"
patch = root.parents[1] / "cmov-diamond.patch"
sources = root / "sources"
paths = [line.split(" b/", 1)[1] for line in patch.read_text().splitlines()
         if line.startswith("diff --git ")]
report = [f"upstream {sha}", f"patch_sha256 {hashlib.sha256(patch.read_bytes()).hexdigest()}"]
with tempfile.TemporaryDirectory(prefix="llvm-bolt-main-check-") as tmp:
    tmp = Path(tmp)
    for name in paths:
        dest = tmp / name
        dest.parent.mkdir(parents=True, exist_ok=True)
        if (sources / name).is_file():
            shutil.copyfile(sources / name, dest)
            report.append(f"{name}: pinned source")
            continue
        url = f"https://raw.githubusercontent.com/llvm/llvm-project/{sha}/{name}"
        try:
            with urlopen(url, timeout=20) as r:
                dest.write_bytes(r.read())
            report.append(f"{name}: HTTP 200")
        except HTTPError as e:
            if e.code != 404:
                raise
            report.append(f"{name}: HTTP 404 (new patch file)")
    run = subprocess.run(["git", "apply", "--verbose", "--check", str(patch)], cwd=tmp,
                         stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
report.extend([f"git apply --verbose --check: exit {run.returncode}", run.stdout.strip()])
record = "\n".join(report) + "\n"
(root / "apply-check.txt").write_text(record)
print(record, end="")
raise SystemExit(run.returncode)
