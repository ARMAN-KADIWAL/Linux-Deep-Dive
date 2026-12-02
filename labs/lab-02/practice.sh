#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    df -h .; findmnt -T .; lsblk -o NAME,FSTYPE,SIZE,MOUNTPOINTS; mount > mounts; test -s mounts
)
printf 'PASS: L02\n'
