#!/usr/bin/env bash
set -euo pipefail
D=$(cd -- "$(dirname -- "$0")" && pwd -P)
B=$(dirname -- "$D")
tc="$B/clang20-lit/sysroot/usr/lib"
export LD_LIBRARY_PATH="$tc/x86_64-linux-gnu"
export PATH="$B/llvm-x86/bin:$PATH"
cl="$tc/llvm-20/bin/clang"
cmake="$D/cmake331/cmake/data/bin/cmake"
rev=8967b2cf0f306f1cbcc6fe22223fd40447972fc3
"$cmake" -S "$D/src/llvm" -B "$D/obj" -G Ninja \
  -DCMAKE_C_COMPILER="$cl" -DCMAKE_CXX_COMPILER="$tc/llvm-20/bin/clang++" \
  -DCMAKE_BUILD_TYPE=Release -DCMAKE_C_FLAGS_RELEASE='-O1 -DNDEBUG' \
  -DCMAKE_CXX_FLAGS_RELEASE='-O1 -DNDEBUG' \
  -DLLVM_ENABLE_PROJECTS='bolt;lld' -DLLVM_TARGETS_TO_BUILD=X86 \
  -DLLVM_ENABLE_ASSERTIONS=ON -DLLVM_INCLUDE_BENCHMARKS=OFF \
  -DLLVM_ENABLE_Z3_SOLVER=OFF -DLLVM_PARALLEL_LINK_JOBS=1 \
  -DLLVM_USE_LINKER="$B/llvm-x86/bin/ld.lld" -DBOLT_ENABLE_RUNTIME=OFF \
  -DBOLT_CLANG_EXE="$cl" -DLLVM_FORCE_VC_REVISION="$rev" \
  -DLLVM_FORCE_VC_REPOSITORY=https://github.com/llvm/llvm-project.git \
  > "$D/configure.log" 2>&1
taskset -c 24-55 ninja -C "$D/obj" -j32 llvm-bolt llvm-mc llvm-objdump llvm-strip llvm-nm FileCheck lld llvm-config > "$D/build.log" 2>&1
taskset -c 24-55 ninja -C "$D/obj" -j32 bolt-test-depends > "$D/test-deps.log" 2>&1
