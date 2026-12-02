#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    printf 'compression test\n%.0s' {1..100} > original; gzip -c original > sample.gz; gunzip -c sample.gz > gzip-restored; bzip2 -c original > sample.bz2; bunzip2 -c sample.bz2 > bzip-restored; cmp original gzip-restored; cmp original bzip-restored
)
printf 'PASS: F19\n'
