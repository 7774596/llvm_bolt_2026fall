"""Download the pinned LLVM BOLT pass sources and produce SHA-256 and search records."""
import concurrent.futures
import hashlib
from pathlib import Path
import re
import time
from urllib.request import urlopen

ROOT = Path(__file__).resolve().parent
SHA = "8967b2cf0f306f1cbcc6fe22223fd40447972fc3"
RAW = f"https://raw.githubusercontent.com/llvm/llvm-project/{SHA}/"

def download(path):
    for attempt in range(3):
        try:
            with urlopen(RAW + path, timeout=20) as r:
                data = r.read()
            file = ROOT / "sources" / path
            file.parent.mkdir(parents=True, exist_ok=True)
            file.write_bytes(data)
            return path, hashlib.sha256(data).hexdigest()
        except OSError:
            if attempt == 2:
                raise
            time.sleep(1)

cmake = "bolt/lib/Passes/CMakeLists.txt"
download(cmake)
project = (ROOT / "sources" / cmake).read_text()
passes = ["bolt/lib/Passes/" + name for name in re.findall(r"^\s*([\w/]+\.cpp)\s*$", project, re.M)]
paths = sorted(passes + [cmake, "bolt/include/bolt/Passes/CMOVConversion.h",
                         "bolt/lib/Target/X86/X86MCPlusBuilder.cpp",
                         "bolt/lib/Rewrite/BinaryPassManager.cpp"])
with concurrent.futures.ThreadPoolExecutor(max_workers=6) as workers:
    manifest = list(workers.map(download, paths))
(ROOT / "SHA256SUMS").write_text("".join(f"{sha}  sources/{path}\n" for path, sha in manifest))
terms = re.compile(r"cmov|conditional[ -]?mov|if[ -]?conversion|diamond|hammock|isIfThenSubgraph", re.I)
with (ROOT / "matches.txt").open("w") as out:
    for name in paths:
        for lineno, line in enumerate((ROOT / "sources" / name).read_text().splitlines(), 1):
            if terms.search(line):
                print(f"{name}:{lineno}:{line}", file=out)
print(f"{len(passes)} LLVMBOLTPasses .cpp sources, {len(paths)} total files")
