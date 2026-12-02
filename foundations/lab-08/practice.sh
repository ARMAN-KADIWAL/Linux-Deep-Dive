#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    seq 1 10 > numbers; test "$(head -n 2 numbers | paste -sd,)" = 1,2; test "$(tail -n 2 numbers | paste -sd,)" = 9,10; grep -Fx 5 numbers; more numbers > viewed; grep -Fx 1 viewed; grep -Fx 10 viewed
)
printf 'PASS: F08\n'
