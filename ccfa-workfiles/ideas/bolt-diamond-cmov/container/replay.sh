#!/bin/sh
set -eu
cd /opt/bolt
sha256sum -c SHA256SUMS >/dev/null
work=$(mktemp -d /tmp/bolt-replay.XXXXXX)
trap 'rm -rf "$work"' EXIT
# Distinct seeds and patterns cover both branch outcomes in each executable.
check_workload() {
  family=$1
  level=$2
  training=$3
  expected=$4
  case "$family" in
    blend) original="workloads/blend-$level.original"; symbol=blend_pixel
           profile="profiles/$level-$training.fdata" ;;
    *) original=workloads/select.original; symbol="select_$family"
       profile="profiles/$family-$training.fdata" ;;
  esac
  case "$family" in
    blend) set -- --funcs=blend_pixel ;;
    *) set -- ;;
  esac
  for variant in off on; do
    if [ "$variant" = on ]; then
      set -- "$@" --cmov-conversion-diamond
    fi
    llvm-bolt "$original" --data "$profile" --lite=0 --verify-cfg \
      --bolt-info=false --cmov-conversion -v=2 "$@" -o "$work/$variant" \
      > "$work/$variant.log" 2>&1 || { cat "$work/$variant.log"; return 1; }
  done
  if [ "$level" = O2 ]; then
    # GCC already produced a conditional move. No BOLT diamond exists.
    disasm=$(llvm-objdump -d --disassemble-symbols="$symbol" "$work/off")
    printf '%s\n' "$disasm" | grep -q '[[:space:]]cmov'
  else
    grep -q "CMOVDiamond: $symbol, converted static $expected/1 " "$work/on.log"
  fi
  if [ "$expected" = 1 ]; then
    disasm=$(llvm-objdump -d --disassemble-symbols="$symbol" "$work/on")
    printf '%s\n' "$disasm" | grep -q '[[:space:]]cmov'
  else
    cmp "$work/off" "$work/on"
  fi
  for pattern in runs shuffled; do
    case "$family" in
      blend) set -- "$pattern" ;;
      *) set -- "$family" "$pattern" ;;
    esac
    for seed in 271828183 271828184; do
      ref=$("$original" "$@" "$seed" 2)
      off=$("$work/off" "$@" "$seed" 2)
      on=$("$work/on" "$@" "$seed" 2)
      [ "$ref" = "$off" ] && [ "$ref" = "$on" ] || {
        echo "Checksum mismatch: $family $level $training $pattern $seed" >&2
        return 1
      }
    done
  done
  printf 'PASS  %-10s %-3s %-10s converted=%s\n' "$family" "$level" "$training" "$expected"
}
for family in scalar projection; do
  check_workload "$family" 64 shuffled 1
  check_workload "$family" 64 runs 0
done
check_workload blend Og shuffled 1
check_workload blend Og runs 0
check_workload blend O2 shuffled 0

# Real-application negative control on symbols held out from profile collection.
program=workloads/llvm-cxxfilt.original
set -- --data profiles/cxxfilt.fdata --cmov-conversion --verify-cfg --lite=0 --bolt-info=false --thread-count=1 -v=2
for variant in off on; do
  if [ "$variant" = on ]; then set -- "$@" --cmov-conversion-diamond; fi
  llvm-bolt "$program" "$@" -o "$work/$variant" > "$work/$variant.log" 2>&1 || {
    cat "$work/$variant.log"
    exit 1
  }
  "$work/$variant" < inputs/cxxfilt.txt > "$work/$variant.stdout"
done
grep -q "CMOVDiamond total: converted static 0/" "$work/on.log"
cmp "$work/off" "$work/on"
"$program" < inputs/cxxfilt.txt > "$work/original.stdout"
cmp "$work/original.stdout" "$work/off.stdout"
cmp "$work/original.stdout" "$work/on.stdout"
echo "PASS  llvm-cxxfilt on held-out symbols, converted=0"

# The Paeth row-filter selector occurs naturally in the libpng 1.6.37 -Og
# build. The same training photographs drive the -O2 application's profile.
for level in Og O2; do
  program="workloads/pngtest-$level.original"
  set -- --data "profiles/pngtest-$level.fdata" --cmov-conversion --verify-cfg --lite=0 --bolt-info=false --thread-count=1 -v=2
  for variant in off on; do
    if [ "$variant" = on ]; then set -- "$@" --cmov-conversion-diamond; fi
    llvm-bolt "$program" "$@" -o "$work/$variant" > "$work/$variant.log" 2>&1 || {
      cat "$work/$variant.log"
      exit 1
    }
  done
  if [ "$level" = Og ]; then
    grep -q 'CMOVDiamond: png_setup_paeth_row.*converted static 1/1 ' "$work/on.log"
    grep -q 'CMOVDiamond total: converted static 1/1 ' "$work/on.log"
  else
    grep -q 'CMOVDiamond total: converted static 0/0 ' "$work/on.log"
    cmp "$work/off" "$work/on"
  fi
  for photo in linpack-pc vplan-early-exit; do
    for variant in original off on; do
      case "$variant" in original) test_program="$program" ;; *) test_program="$work/$variant" ;; esac
      "$test_program" "inputs/$photo.png" "$work/$variant.png" > "$work/$variant.png.log"
    done
    cmp "$work/original.png" "$work/off.png"
    cmp "$work/original.png" "$work/on.png"
  done
  echo "PASS  pngtest -$level on two LLVM documentation images"
done
