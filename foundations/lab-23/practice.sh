#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    lscpu > cpu; free -h > memory; df -h . > disk; test -s cpu && test -s memory && test -s disk; head -n 3 cpu; cat memory disk
)
printf 'PASS: F23\n'
