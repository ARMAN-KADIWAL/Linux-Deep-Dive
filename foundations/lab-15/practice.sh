#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    sleep 30 & pid=$!; trap 'kill "$pid" 2>/dev/null || true' EXIT; kill -STOP "$pid"; sleep .05; ps -o stat= -p "$pid" | grep '^T'; kill -CONT "$pid"; kill "$pid"; wait "$pid" || test "$?" -eq 143
)
printf 'PASS: F15\n'
