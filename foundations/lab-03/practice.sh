#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    touch empty.txt; test ! -s empty.txt; printf 'Linux\n' > note.txt; cat note.txt; grep -Fx Linux note.txt; rm empty.txt; test ! -e empty.txt
)
printf 'PASS: F03\n'
