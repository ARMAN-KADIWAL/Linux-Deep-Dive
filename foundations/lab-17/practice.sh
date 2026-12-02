#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    ip -brief addr show lo; ip -o addr show lo | grep -F 127.0.0.1; getent hosts localhost
)
printf 'PASS: F17\n'
