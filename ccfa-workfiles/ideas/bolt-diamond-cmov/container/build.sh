#!/usr/bin/env bash
# Build a linux/amd64 Docker archive from the local BOLT and recorded profiles.
set -euo pipefail
export LC_ALL=C
here=$(cd "$(dirname "$0")" && pwd)
project=$(dirname "$here")
repo=$(cd "$project/../../.." && pwd)
tools=${BOLT_BIN:-"$project/build/llvm-x86/bin"}
blend=${BLEND_PROFILES:-"$project/build/blend-round2"}
select=${SELECT_PROFILES:-"$project/build/experiment"}
cxx=${CXXFILT_PROFILES:-"$project/build/experiment-cxxfilt"}
png=${PNG_PROFILES:-"$project/build/experiment-libpng-source"}
out=${1:-"$project/build/delivery"}
tag="bolt-diamond:${BOLT_IMAGE_TAG:-23.1.6-v2}"

for tool in umoci skopeo bwrap busybox; do
  command -v "$tool" >/dev/null || { echo "Missing program: $tool" >&2; exit 1; }
done
if [[ -e "$out" ]]; then
  echo "Output directory already exists: $out" >&2
  exit 1
fi
# Verify that the measured profile accompanies the ELF used for its collection.
python3 - "$blend" "$select" "$cxx" "$png" <<'PY'
import hashlib, json, sys
from pathlib import Path
blend, select, cxx, png = map(Path, sys.argv[1:])
def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()
def check(a, b):
    if a != b:
        raise SystemExit(f"Profile/input hash mismatch: {a} != {b}")
for level, pattern in (("Og", "shuffled"), ("Og", "runs"), ("O2", "shuffled")):
    prefix = blend / f"{level}-{pattern}"
    info = json.loads(prefix.with_suffix(".profile.json").read_text())
    check(info["elf_sha256"], digest(blend / f"blend-{level}.original"))
    check(info["profile_sha256"], digest(prefix.with_suffix(".fdata")))
check(json.loads((select / "summary.json").read_text())["input_sha256"],
      digest(select / "select.original"))
info = json.loads((cxx / "summary.json").read_text())
check(info["elf_sha256"]["original"], digest(cxx / "llvm-cxxfilt.original"))
check(info["profile_sha256"], digest(cxx / "train.fdata"))
check(info["corpus"]["test"]["sha256"], digest(cxx / "test.txt"))
for level in ("Og", "O2"):
    folder = png / level
    hashes = {path: value for value, path in
              (line.split() for line in (folder / "hashes.txt").read_text().splitlines())}
    check(hashes["pngtest.original"], digest(folder / "pngtest.original"))
PY

mkdir -p "$(dirname "$out")"
work=$(mktemp -d "$(dirname "$out")/.bolt-image.XXXXXXXX")
trap 'rm -rf "$work"' EXIT
root="$work/root"
app="$root/opt/bolt"
mkdir -p "$app"/{workloads,profiles,source,inputs} "$root"/{bin,tmp,proc,dev,usr/bin,usr/share/doc}
chmod 1777 "$root/tmp"
install -m755 "$tools/llvm-bolt" "$tools/llvm-objdump" "$root/usr/bin/"
install -m755 "$(command -v busybox)" "$root/bin/busybox"
for applet in sh cat cmp grep mktemp rm sha256sum; do ln -s busybox "$root/bin/$applet"; done
install -m755 "$here/replay.sh" "$app/"
install -m755 "$select/select.original" "$blend/blend-Og.original" "$blend/blend-O2.original" "$app/workloads/"
install -m755 "$cxx/llvm-cxxfilt.original" "$app/workloads/"
install -m644 "$cxx/train.fdata" "$app/profiles/cxxfilt.fdata"
install -m644 "$cxx/test.txt" "$app/inputs/cxxfilt.txt"
install -m644 "$select"/{scalar,projection}-{shuffled,runs}.fdata "$app/profiles/"
for prefix in Og-shuffled Og-runs O2-shuffled; do
  install -m644 "$blend/$prefix.fdata" "$blend/$prefix.profile.json" "$app/profiles/"
done
install -m644 "$project/benchmark"/{blend.c,blend_driver.c,driver.c,select.S,run.py,run_blend.py,cxxfilt.py} "$app/source/"
install -m644 "$repo/LICENSE.TXT" "$root/usr/share/doc/LICENSE-LLVM.txt"
install -m644 "$png/source/LICENSE" "$root/usr/share/doc/LICENSE-libpng.txt"
install -m644 "$repo/llvm/docs/linpack-pc.png" "$repo/llvm/docs/vplan-early-exit.png" "$app/inputs/"
for level in Og O2; do
  install -m755 "$png/$level/pngtest.original" "$app/workloads/pngtest-$level.original"
  install -m644 "$png/$level/train.fdata" "$app/profiles/pngtest-$level.fdata"
done
packages=(busybox-static libc6 libgcc-s1 libstdc++6 zlib1g)
if ldd "$tools/llvm-bolt" | grep -F 'liblzma.so' >/dev/null; then packages+=(liblzma5); fi
for package in "${packages[@]}"; do
  mkdir -p "$root/usr/share/doc/$package"
  cp -L "/usr/share/doc/$package/copyright" "$root/usr/share/doc/$package/"
  dpkg-query -W -f='${binary:Package}\t${Version}\n' "$package:amd64" >> "$app/packages.tsv"
done
cp -LR /usr/share/common-licenses "$root/usr/share/"
# ldd reports transitive libraries as well as the ELF interpreter. Preserve
# their loader-visible paths, including the interpreter's /lib64 location.
for elf in "$root"/usr/bin/* "$app"/workloads/*; do
  while read -r library; do cp --parents -L "$library" "$root/"; done < <(
    ldd "$elf" | awk '$2 == "=>" && $3 ~ /^\// {print $3} $1 ~ /^\// {print $1}'
  )
done
(
  cd "$app"
  sha256sum workloads/* profiles/* source/* inputs/* ../../usr/bin/llvm-bolt ../../usr/bin/llvm-objdump > SHA256SUMS
)
tar --sort=name --format=gnu --owner=0 --group=0 --numeric-owner --mtime=@0 -cf "$work/root.tar" -C "$root" .
oci="$work/oci"
umoci init --layout "$oci"
umoci new --image "$oci:latest"
umoci raw add-layer --history.created 1970-01-01T00:00:00Z \
  --history.created_by "Copy BOLT, recorded inputs and runtime libraries" \
  --image "$oci:latest" "$work/root.tar"
umoci config --no-history --created 1970-01-01T00:00:00Z --architecture amd64 --os linux \
  --config.env PATH=/usr/bin:/bin --config.env LC_ALL=C --config.workingdir /opt/bolt \
  --config.cmd /opt/bolt/replay.sh --image "$oci:latest"

# Test the exported archive. Accept unsigned local images for these two copies.
deliver="$work/delivery"
mkdir "$deliver"
archive="$deliver/bolt-diamond-amd64.tar"
skopeo --insecure-policy copy "oci:$oci:latest" "docker-archive:$archive:$tag"
skopeo inspect "docker-archive:$archive" > "$deliver/image-inspect.json"
skopeo inspect --config "docker-archive:$archive" > "$deliver/image-config.json"
tar -xOf "$archive" manifest.json > "$deliver/docker-manifest.json"
python3 - "$deliver" "$tag" <<'PYTAG'
import json, sys
from pathlib import Path
out, tag = Path(sys.argv[1]), sys.argv[2]
manifest, = json.loads((out / "docker-manifest.json").read_text())
config = json.loads((out / "image-config.json").read_text())
if "docker.io/library/" + tag not in manifest["RepoTags"]:
    raise SystemExit("Missing Docker image tag")
if (config["architecture"], config["os"], config["config"]["Cmd"]) != (
        "amd64", "linux", ["/opt/bolt/replay.sh"]):
    raise SystemExit("Unexpected image architecture, OS or default command")
PYTAG
skopeo --insecure-policy copy "docker-archive:$archive" "oci:$work/loaded:replay"
umoci unpack --rootless --image "$work/loaded:replay" "$work/bundle"
bwrap --unshare-all --ro-bind "$work/bundle/rootfs" / --proc /proc --dev /dev --tmpfs /tmp \
  --clearenv --setenv PATH /usr/bin:/bin --setenv LC_ALL C --chdir /opt/bolt \
  -- /opt/bolt/replay.sh | tee "$deliver/replay.log"
(cd "$deliver"; sha256sum bolt-diamond-amd64.tar > SHA256SUMS)
mv "$deliver" "$out"
echo "Wrote $out/bolt-diamond-amd64.tar ($tag)"
