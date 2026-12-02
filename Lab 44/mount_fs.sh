#!/bin/bash
set -euo pipefail
case "${1:---plan}" in
  --plan) echo 'Plan: create and mount a fresh ext4 image'; exit 0;;
  --apply) ;;
  *) exit 2;;
esac
(( EUID == 0 )) || { echo 'Use root in a disposable VM' >&2; exit 1; }
for cmd in mkfs.ext4 mount findmnt; do command -v "$cmd" >/dev/null || { echo "Missing $cmd" >&2; exit 1; }; done
workspace=$(mktemp -d /tmp/linux-mount.XXXXXXXX)
mkdir "$workspace/data"
truncate -s 128M "$workspace/disk.img"
mkfs.ext4 "$workspace/disk.img"
mount -o loop,nodev,nosuid,noexec "$workspace/disk.img" "$workspace/data"
findmnt --mountpoint "$workspace/data"
printf 'mount test\n' > "$workspace/data/testfile.txt"
printf 'Workspace: %s\n' "$workspace"
