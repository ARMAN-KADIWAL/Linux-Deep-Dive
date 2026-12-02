#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    printf '1234567890' > small; truncate -s 1024 large; test "$(stat -c %s small)" = 10; test "$(stat -c %s large)" = 1024; du -ah .; df -h .
)
printf 'PASS: F24\n'
