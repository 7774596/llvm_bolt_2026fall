#!/usr/bin/env bash
# Round-trip held-out LLVM documentation images with Ubuntu's stock libpng example.
set -euo pipefail
export LC_ALL=C
if [[ $# != 5 ]]; then
  echo "usage: pngtest.sh prepare|compare OUT LLVM_BIN PREVIOUS_BOLT CPU" >&2
  exit 2
fi
stage=$1
out=$(realpath -m "$2")
tools=$(realpath "$3")
previous=$(realpath "$4")
cpu=$5
root=$(git -C "$(dirname "$0")" rev-parse --show-toplevel)
inputs=$root/llvm/docs
if [[ $stage == prepare ]]; then
  mkdir "$out"
  cd "$out"
  dpkg-query -W libpng-dev zlib1g-dev > packages.tsv
  gcc -O2 -fno-pie -no-pie -Wl,--emit-relocs /usr/share/doc/libpng-dev/examples/pngtest.c \
    -Wl,-Bstatic -lpng16 -lz -Wl,-Bdynamic -lm -o pngtest.original
  train=()
  for ((i=0; i<48; i++)); do
    train+=("$inputs/llvm_telemetry_design.png" "$inputs/speculative_load_hardening_microbenchmarks.png")
  done
  taskset -c "$cpu" perf record --no-buildid-cache -e cycles:u -j any,u -c 4099 \
    -o train.perf.data -- ./pngtest.original -m "${train[@]}" > train.stdout 2>record.log
  "$tools/perf2bolt" -p train.perf.data -o train.fdata pngtest.original > aggregate.log 2>&1
elif [[ $stage == compare ]]; then
  cd "$out"
  for variant in off v1 v2; do
    bolt="$tools/llvm-bolt"
    flags=(--cmov-conversion --verify-cfg --lite=0 --thread-count=1 --bolt-info=false -v=2)
    if [[ $variant == v1 ]]; then bolt=$previous; fi
    if [[ $variant != off ]]; then flags+=(--cmov-conversion-diamond); fi
    "$bolt" pngtest.original -o "pngtest.$variant" --data train.fdata "${flags[@]}" > "$variant.log" 2>&1
  done
  for variant in v1 v2; do
    if grep -Eq 'CMOVDiamond total: converted static 0/' "$variant.log"; then
      cmp pngtest.off "pngtest.$variant"
    fi
  done
  for variant in original off v1 v2; do
    for name in linpack-pc vplan-early-exit; do
      "./pngtest.$variant" "$inputs/$name.png" "$name.$variant.png" > "$name.$variant.log"
      cmp "$name.original.png" "$name.$variant.png"
    done
  done
  sha256sum pngtest.{original,off,v1,v2} *.png > hashes.txt
  grep 'CMOVDiamond total' v1.log v2.log
else
  exit 2
fi
