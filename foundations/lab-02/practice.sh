#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    mkdir -p old/sub; mv old renamed; test -d renamed/sub; rmdir renamed/sub renamed; test ! -e renamed
)
printf 'PASS: F02\n'
