#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    mkdir source restored; printf 'archive me\n' > source/file; tar -czf sample.tar.gz source; tar -tzf sample.tar.gz | grep -Fx source/file; tar -xzf sample.tar.gz -C restored; cmp source/file restored/source/file
)
printf 'PASS: F18\n'
