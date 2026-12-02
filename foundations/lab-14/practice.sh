#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    sleep 30 & pid=$!; trap 'kill "$pid" 2>/dev/null || true' EXIT; ps -p "$pid" -o pid,comm; kill "$pid"; wait "$pid" || test "$?" -eq 143; ! kill -0 "$pid" 2>/dev/null
)
printf 'PASS: F14\n'
