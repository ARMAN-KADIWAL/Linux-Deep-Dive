#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    lsblk -o NAME,TYPE,SIZE,FSTYPE; cat /proc/partitions > partitions; grep -F major partitions
)
printf 'PASS: L39\n'
