#!/usr/bin/env bash
set -euo pipefail
D=$(cd -- "$(dirname -- "$0")" && pwd -P)
B=$(dirname -- "$D")
export LD_LIBRARY_PATH="$B/clang20-lit/sysroot/usr/lib/x86_64-linux-gnu"
export PATH="$D/obj/bin:$PATH"
b="$D/obj/bin"
"$b/llvm-bolt" --version > "$D/llvm-bolt.version"
"$b/llvm-config" --version > "$D/llvm-config.version"
sha256sum "$b/llvm-bolt" "$b/llvm-objdump" "$b/ld.lld" "$b/FileCheck" "$b/llvm-strip" "$b/llvm-mc" "$b/llvm-nm" > "$D/tool-sha256.txt"
taskset -c 60-63 "$b/llvm-lit" -av -j3 --filter='^BOLT :: X86/cmov-conversion.*\.s$' "$D/obj/tools/bolt/test" > "$D/cmov-lit.log" 2>&1
