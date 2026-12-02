#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    ping -c 1 -W 2 127.0.0.1; ip route get 127.0.0.1
)
printf 'PASS: L35\n'
