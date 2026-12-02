#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    mkdir source destination; printf 'transfer\n' > source/note; rsync -a --checksum source/ destination/; cmp source/note destination/note; rsync -an --itemize-changes source/ destination/ > dry-run; test ! -s dry-run
)
printf 'PASS: L25\n'
