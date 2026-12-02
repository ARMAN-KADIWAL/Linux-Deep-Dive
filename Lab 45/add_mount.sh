#!/bin/bash
set -euo pipefail
device=${1:-}; target=${2:-}; fs=${3:-}
[[ -n $device && $target =~ ^/mnt/[a-zA-Z0-9_-]+$ ]] || { echo 'Usage: add_mount.sh device /mnt/name ext4|xfs' >&2; exit 2; }
case "$fs" in ext4|xfs) ;; *) exit 2;; esac
uuid=$(blkid -s UUID -o value -- "$device")
actual=$(blkid -s TYPE -o value -- "$device")
[[ $uuid =~ ^[a-fA-F0-9-]+$ && $actual == "$fs" ]] || { echo 'UUID or filesystem mismatch' >&2; exit 1; }
pass=2; [[ $fs == xfs ]] && pass=0
printf 'UUID=%s %s %s defaults,nofail 0 %s\n' "$uuid" "$target" "$fs" "$pass"
