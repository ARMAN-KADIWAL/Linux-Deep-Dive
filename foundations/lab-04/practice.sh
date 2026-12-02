#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    printf 'original\n' > note.txt; vim -Nu NONE -n -es note.txt -c 's/original/edited/' -c 'wq'; grep -Fx edited note.txt
)
printf 'PASS: F04\n'
