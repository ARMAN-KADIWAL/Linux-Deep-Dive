#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    printf 'shared\n' > original; ln original hard; ln -s original soft; test "$(stat -c %i original)" = "$(stat -c %i hard)"; test -L soft; rm original; test -f hard && test ! -e soft; grep -Fx shared hard
)
printf 'PASS: F09\n'
