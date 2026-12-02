#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    printf 'zip test\n' > original; zip -q sample.zip original; unzip -t sample.zip; mkdir restored; unzip -q sample.zip -d restored; cmp original restored/original
)
printf 'PASS: F20\n'
