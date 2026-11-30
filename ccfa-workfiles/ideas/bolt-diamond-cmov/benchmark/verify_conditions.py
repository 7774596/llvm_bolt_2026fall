#!/usr/bin/env python3
"""Exercise all x86 Jcc codes and MOV alias cases with a deterministic profile."""

import argparse
import hashlib
import itertools
import json
from pathlib import Path
import re
import struct
import subprocess
import sys

CONDITIONS = "o no b ae e ne be a s ns p np l ge le g".split()
SHAPES = ("distinct", "taken_self", "fall_self", "same", "both_self")
WIDTHS = (32, 64)
MASK64 = (1 << 64) - 1
INPUTS = (0, 1, 2, 3, 0x10, (1 << 63) - 1, 1 << 63, MASK64)
YES = 0x1234567811223344
NO = 0x7654321088776655
OLD = 0xFEDCBA98AABBCCDD
CASES = list(itertools.product(WIDTHS, SHAPES, CONDITIONS))


def symbol(width, shape, cc):
    return f"case_{width}_{shape}_{cc}"


def choices(shape, yes, no, old):
    if shape == "taken_self":
        return old, no
    if shape == "fall_self":
        return yes, old
    if shape == "same":
        return yes, yes
    if shape == "both_self":
        return old, old
    return yes, no


def compare(lhs, rhs):
    """Model the six x86 arithmetic flags set by cmpq rhs, lhs."""
    difference = (lhs - rhs) & MASK64
    carry = lhs < rhs
    parity = (difference & 0xff).bit_count() % 2 == 0
    aux = bool((lhs ^ rhs ^ difference) & 0x10)
    zero = difference == 0
    sign = bool(difference >> 63)
    overflow = bool(((lhs ^ rhs) & (lhs ^ difference)) >> 63)
    flags = carry | parity << 2 | aux << 4 | zero << 6 | sign << 7 | overflow << 11
    less = sign != overflow
    conditions = (overflow, not overflow, carry, not carry, zero, not zero,
                  carry or zero, not (carry or zero), sign, not sign, parity,
                  not parity, less, not less, less or zero, not (less or zero))
    return flags, dict(zip(CONDITIONS, conditions, strict=True))


def write_sources(out):
    assembly = [".text"]
    names = []
    for width, shape, cc in CASES:
        name = symbol(width, shape, cc)
        names.append(name)
        yes, no, old = ("%rdx", "%rcx", "%rax") if width == 64 else ("%edx", "%ecx", "%eax")
        taken, fall = choices(shape, yes, no, old)
        move = "movq" if width == 64 else "movl"
        assembly.append(f"""
.globl {name}
.type {name},@function
{name}:
  movq %r8, %rax
  cmpq %rsi, %rdi
{name}_branch: j{cc} {name}_taken
{name}_fall:   {move} {fall}, {old}
{name}_jump:   jmp {name}_join
{name}_taken:  {move} {taken}, {old}
{name}_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size {name}, .-{name}
# FDATA: 0 [unknown] 0 1 {name} 0 0 10000
# FDATA: 1 {name} #{name}_branch# 1 {name} #{name}_taken# 2400 5000
# FDATA: 1 {name} #{name}_branch# 1 {name} #{name}_fall# 0 5000
# FDATA: 1 {name} #{name}_jump# 1 {name} #{name}_join# 0 5000""")
    assembly.append('.section .note.GNU-stack,"",@progbits')
    (out / "cases.S").write_text("\n".join(assembly) + "\n")

    declarations = "\n".join(f"extern Case {name};" for name in names)
    entries = ",\n".join(names)
    inputs = ", ".join(f"UINT64_C({n:#x})" for n in INPUTS)
    driver = f"""
#include <stdint.h>
#include <stdio.h>
typedef struct {{ uint64_t value, flags; }} Result;
typedef Result Case(uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);
{declarations}
static Case *const cases[] = {{ {entries} }};
static const uint64_t inputs[] = {{ {inputs} }};
int main(void) {{
  for (unsigned i = 0; i < sizeof(cases) / sizeof(*cases); ++i)
    for (unsigned x = 0; x < sizeof(inputs) / sizeof(*inputs); ++x)
      for (unsigned y = 0; y < sizeof(inputs) / sizeof(*inputs); ++y) {{
        Result r = cases[i](inputs[x], inputs[y], UINT64_C({YES:#x}),
                             UINT64_C({NO:#x}), UINT64_C({OLD:#x}));
        if (fwrite(&r, sizeof(r), 1, stdout) != 1) return 1;
      }}
  return fflush(stdout) != 0;
}}
"""
    (out / "driver.c").write_text(driver)


def build_fixture(out):
    write_sources(out)
    linker = Path(__file__).resolve().parents[4] / "bolt/test/link_fdata.py"
    for cmd in (
        ["gcc", "-c", "cases.S", "-o", "cases.o"],
        [sys.executable, linker, "cases.S", "cases.o", "input.fdata"],
        ["strip", "--strip-unneeded", "cases.o"],
        ["gcc", "-Wall", "-Wextra", "-O2", "-fno-pie", "-no-pie", "-Wl,--emit-relocs",
         "cases.o", "driver.c", "-o", "original"],
    ):
        subprocess.run(cmd, cwd=out, check=True)


def verify(path):
    data = subprocess.check_output([path])
    words = struct.Struct("<QQ")
    expected_bytes = len(CASES) * len(INPUTS) ** 2 * words.size
    if len(data) != expected_bytes:
        raise ValueError(f"{path}: expected {expected_bytes} bytes, got {len(data)}")
    actual = words.iter_unpack(data)
    for width, shape, cc in CASES:
        mask = (1 << width) - 1
        outcomes = set()
        for lhs, rhs in itertools.product(INPUTS, repeat=2):
            flags, conditions = compare(lhs, rhs)
            condition = conditions[cc]
            outcomes.add(condition)
            taken, fall = choices(shape, YES, NO, OLD)
            expected = ((taken if condition else fall) & mask, flags)
            got = next(actual)
            if got != expected:
                raise ValueError(f"{path}: {width}/{shape}/{cc} lhs={lhs:#x} "
                                 f"rhs={rhs:#x} returned {got}, expected {expected}")
        if outcomes != {False, True}:
            raise ValueError(f"{cc} did not exercise both outcomes")
    return hashlib.sha256(data).hexdigest()


def rewrite(out, name, bolt):
    cmd = [bolt, "original", "--data", "input.fdata", "-o", name,
           "--cmov-conversion", "--verify-cfg", "--lite=0", "--bolt-info=false", "-v=2"]
    if name != "off":
        cmd.append("--cmov-conversion-diamond")
    run = subprocess.run(cmd, cwd=out, text=True, stdout=subprocess.PIPE,
                         stderr=subprocess.STDOUT)
    (out / f"{name}.log").write_text(run.stdout)
    run.check_returncode()
    converted = set(re.findall(
        r"CMOVDiamond: (case_\w+), converted static 1/1 ", run.stdout))
    expected = {symbol(width, shape, cc) for width, shape, cc in CASES
                if name == "v2" or (name == "v1" and width == 64
                                    and shape in ("distinct", "same"))}
    if expected != converted:
        raise ValueError(f"{name} unexpected static coverage. Missing {sorted(expected - converted)}, "
                         f"extra {sorted(converted - expected)}")
    with bolt.open("rb") as stream:
        bolt_digest = hashlib.file_digest(stream, "sha256").hexdigest()
    return {"converted_functions": len(converted), "bolt_sha256": bolt_digest,
            "output_sha256": verify(out / name)}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--bolt", required=True, type=Path, help="revised llvm-bolt")
    parser.add_argument("--prior-bolt", type=Path, help="first-revision llvm-bolt")
    parser.add_argument("--out", required=True, type=Path)
    args = parser.parse_args()
    out = args.out.resolve()
    out.mkdir(exist_ok=True, parents=True)
    build_fixture(out)
    result = {"functions": len(CASES), "cases_per_binary": len(CASES) * len(INPUTS) ** 2,
              "flags_at_join": ["CF", "PF", "AF", "ZF", "SF", "OF"],
              "original": {"output_sha256": verify(out / "original")}}
    variants = [("off", args.bolt), ("v2", args.bolt)]
    if args.prior_bolt:
        variants.insert(1, ("v1", args.prior_bolt))
    for variant, binary in variants:
        result[variant] = rewrite(out, variant, binary.resolve())
    summary = json.dumps(result, indent=2) + "\n"
    (out / "summary.json").write_text(summary)
    print(summary, end="")


if __name__ == "__main__":
    main()
