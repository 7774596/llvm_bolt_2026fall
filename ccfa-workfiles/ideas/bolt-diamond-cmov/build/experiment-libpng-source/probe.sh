#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C
out=$(cd "$(dirname "$0")" && pwd)
b=$(dirname "$out")/llvm-x86/bin
prior=$(dirname "$out")/revision1/bin/llvm-bolt
photos=$(python3 -c 'from pathlib import Path; import skimage;print(Path(skimage.__file__).parent/"data")')
for f in grass.png camera.png brick.png coins.png; do
  test -f "$photos/$f" && sha256sum "$photos/$f"
done > "$out/photo-sha256.txt"
for level in Og O2; do
  dir=$out/$level
  cmake --fresh -S "$out/source" -B "$dir/obj" -G Ninja -DPNG_SHARED=OFF -DPNG_TESTS=OFF \
    -DCMAKE_EXE_LINKER_FLAGS=-no-pie -DZLIB_LIBRARY=/usr/lib/x86_64-linux-gnu/libz.a -DM_LIBRARY=/usr/lib/x86_64-linux-gnu/libm.so -DPNG_STATIC=ON "-DCMAKE_C_FLAGS=-$level" > "$out/$level-configure.log" 2>&1
  ninja -C "$dir/obj" -j4 png_static > "$dir/build.log"
  cd "$dir"
  gcc "-$level" -fno-pie -no-pie -Wl,--emit-relocs -I"$dir/obj" -I"$out/source" \
    "$out/source/pngtest.c" "$dir/obj/libpng16.a" -Wl,-Bstatic -lz -Wl,-Bdynamic -lm -o pngtest.original
  train=()
  for ((i=0;i<30;++i)); do train+=("$photos/grass.png" "$photos/camera.png"); done
  taskset -c 8 perf record --no-buildid-cache -e cycles:u -j any,u -c 4099 -o train.perf.data \
    -- ./pngtest.original -m "${train[@]}" > train.log 2> record.log
  "$b/perf2bolt" -p train.perf.data -o train.fdata pngtest.original > aggregate.log 2>&1
  for v in off v1 v2; do
    tool=$b/llvm-bolt
    opts=(--cmov-conversion --bolt-info=false --verify-cfg --thread-count=1 --lite=0 -v=2)
    if [[ $v != off ]]; then opts+=(--cmov-conversion-diamond); fi
    if [[ $v == v1 ]]; then tool=$prior; fi
    "$tool" pngtest.original -o "pngtest.$v" --data train.fdata "${opts[@]}" > "$v.log" 2>&1
  done
  for v in original off v1 v2; do
    for sample in coins brick; do
      ./pngtest."$v" "$photos/$sample.png" "$sample.$v.png" > "$sample.$v.log"
      cmp "$sample.original.png" "$sample.$v.png"
    done
  done
  sha256sum pngtest.{original,off,v1,v2} > hashes.txt
  grep 'CMOVDiamond total:' v1.log v2.log
done
