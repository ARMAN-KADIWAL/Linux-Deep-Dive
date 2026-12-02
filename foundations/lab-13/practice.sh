#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    printf 'pear\napple\n' > out; printf 'banana\n' >> out; sort out | head -n 1 | grep -Fx apple; printf 'warning\n' >&2; { printf 'error\n' >&2; } 2> err; grep -Fx error err
)
printf 'PASS: F13\n'
