#!/usr/bin/env bash
set -euo pipefail
D=$(cd -- "$(dirname -- "$0")" && pwd -P)
export LD_LIBRARY_PATH="$D/clang23/sysroot/usr/lib/x86_64-linux-gnu"
export PATH="$D/obj/bin:$PATH"
taskset -c 60-63 "$D/obj/bin/llvm-lit" -v -j4 --filter='^BOLT :: X86/' "$D/rt-clang23/test" > "$D/final-x86-lit.log" 2>&1
sha256sum --check "$D/tool-sha256.txt" > "$D/x86-lit-tools-verified.log"
