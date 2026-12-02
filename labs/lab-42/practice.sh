#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    truncate -s 32M disk.img; mkfs.ext4 -q -F disk.img; test "$(blkid -p -s TYPE -o value disk.img)" = ext4; e2fsck -fn disk.img
)
printf 'PASS: L42\n'
