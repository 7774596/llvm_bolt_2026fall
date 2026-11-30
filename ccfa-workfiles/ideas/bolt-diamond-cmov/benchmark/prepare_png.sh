#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C
if [[ $# != 5 ]]; then
  echo "usage: prepare_png.sh NEW_OUT LLVM_BIN PREVIOUS_BOLT PHOTO_DIR CPU" >&2
  exit 2
fi
out=$(realpath -m "$1")
b=$(realpath "$2")
prior=$(realpath "$3")
photos=$(realpath "$4")
cpu=$5
mkdir "$out"
commit=a40189cf881e9f0db80511c382292a5604c3c3d1
curl --fail --show-error --silent --location \
  "https://codeload.github.com/pnggroup/libpng/tar.gz/$commit" -o "$out/libpng.tar.gz"
(cd "$out" && echo "ed747514984fddf095142aa85e983111f13d64b877b1065ed0d990f7adb31eb7  libpng.tar.gz" | sha256sum -c -)
mkdir "$out/source"
tar -xf "$out/libpng.tar.gz" -C "$out/source" --strip-components=1
for f in grass.png camera.png brick.png coins.png; do
  sha256sum "$photos/$f"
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
  taskset -c "$cpu" perf record --no-buildid-cache -e cycles:u -j any,u -c 4099 -o train.perf.data \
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
  cmp pngtest.off pngtest.v1
  if [[ $level == O2 ]]; then cmp pngtest.off pngtest.v2; fi
  grep 'CMOVDiamond total:' v1.log v2.log
done
