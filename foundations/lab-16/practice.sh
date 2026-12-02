#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    bash -O expand_aliases -c $'alias greet="echo hello"\ngreet\nunalias greet\n! alias greet 2>/dev/null' | grep -Fx hello
)
printf 'PASS: F16\n'
