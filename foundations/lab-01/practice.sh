#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    mkdir -p alpha/beta; touch alpha/.hidden; cd alpha/beta; test "$(basename "$PWD")" = beta; cd ..; ls -a | grep -Fx .hidden; ls -l; pwd
)
printf 'PASS: F01\n'
