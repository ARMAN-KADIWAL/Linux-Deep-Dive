#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    mkdir source restored; printf 'backup payload\n' > source/note; cp source/note source/copy; mv source/copy source/renamed; find source -name renamed | grep -Fx source/renamed; rm source/renamed; tar -czf backup.tgz source; tar -xzf backup.tgz -C restored; cmp source/note restored/source/note
)
printf 'PASS: L03\n'
