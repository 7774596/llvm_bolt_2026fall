"""Observe the CFA immediately before selecting the taken arm with GDB."""
from pathlib import Path
import os
import re
import subprocess
import sys

out = Path(__file__).resolve().parent
build = out.parents[1]
repo = build.parents[3]
tools = build / "llvm-x86/bin"
source = repo / "bolt/test/X86/cmov-conversion-diamond-cfi.s"
for cmd in (
    [tools / "llvm-mc", "-filetype=obj", "-triple=x86_64-unknown-linux", source,
     "-o", "cases.o"],
    [sys.executable, repo / "bolt/test/link_fdata.py", source, "cases.o", "input.fdata"],
    [tools / "llvm-strip", "--strip-unneeded", "cases.o"],
    [tools / "ld.lld", "--emit-relocs", "cases.o", "-o", "original"],
):
    subprocess.run(cmd, check=True, cwd=out)

for variant, bolt in (("v1", build / "revision1/bin/llvm-bolt"),
                      ("v2", tools / "llvm-bolt")):
    with (out / f"{variant}.rewrite.log").open("w") as log:
        subprocess.run([bolt, "original", "--data", "input.fdata", "-o", variant,
                        "--lite=0", "--verify-cfg", "--cmov-conversion",
                        "--cmov-conversion-diamond", "-v=2"],
                       stdout=log, stderr=subprocess.STDOUT, cwd=out, check=True)
    asm = subprocess.check_output(
        [tools / "llvm-objdump", "-d", "--no-show-raw-insn",
         "--disassemble-symbols=CfaReg", out / variant], text=True)
    (out / f"{variant}.asm").write_text(asm)
    addr = re.search(r"^\s*([\da-f]+):\s+(?:cmovneq|movq)\s+%rsi, %rax$",
                     asm, flags=re.MULTILINE).group(1)
    output = subprocess.check_output(
        ["gdb", "--nx", "--batch", "-ex", "set debuginfod enabled off",
         "-ex", f"break *0x{addr}", "-ex", "run",
         "-ex", 'printf "CFA_MATCH=%d\\n", $rax == $rsp + 8', "-ex", "bt 2",
         str(out / variant)], env={**os.environ, "LC_ALL":"C"},
        text=True, stderr=subprocess.STDOUT)
    (out / f"{variant}.gdb.log").write_text(output)
    expected = int(variant == "v2")
    if f"CFA_MATCH={expected}" not in output:
        raise ValueError(f"Unexpected {variant} CFA:\n{output}")
    print(variant, output, sep="\n")
