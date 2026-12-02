#!/bin/bash
set -euo pipefail
fs=${1:-ext4}; mode=${2:---plan}
case "$fs" in ext4|xfs) ;; *) echo 'Unsupported filesystem' >&2; exit 2;; esac
case "$mode" in
  --plan) echo "Plan: format a new 512 MiB image as $fs and mount it temporarily"; exit 0;;
  --apply) ;;
  *) exit 2;;
esac
(( EUID == 0 )) || { echo 'Use root in a disposable VM' >&2; exit 1; }
for cmd in "mkfs.$fs" mount umount mountpoint; do command -v "$cmd" >/dev/null || { echo "Missing $cmd" >&2; exit 1; }; done
workspace=$(mktemp -d)
image="$workspace/disk.img"; target="$workspace/data"
mkdir "$target"; truncate -s 512M "$image"
cleanup() {
  if mountpoint -q "$target"; then umount "$target" || { echo "Preserved $workspace" >&2; return 1; }; fi
  echo "Scratch image retained: $image"
}
trap cleanup EXIT
"mkfs.$fs" "$image"
mount -o loop,nodev,nosuid,noexec "$image" "$target"
findmnt --mountpoint "$target"
printf 'filesystem test\n' > "$target/test.txt"
grep -Fx 'filesystem test' "$target/test.txt"
df -hT "$target"
