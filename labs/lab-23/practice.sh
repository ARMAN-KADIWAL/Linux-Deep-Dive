#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    nice -n 5 sleep 30 & pid=$!; trap 'kill "$pid" 2>/dev/null || true' EXIT; sleep .1; ps -p "$pid" -o pid,ni,comm; renice 10 -p "$pid"; test "$(ps -p "$pid" -o ni= | tr -d ' ')" = 10; kill "$pid"; wait "$pid" || test "$?" -eq 143
)
printf 'PASS: L23\n'
