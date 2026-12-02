#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    mkdir copies; touch a.txt b.txt c.log; cp -- *.txt copies/; test -f copies/a.txt && test -f copies/b.txt && test ! -e copies/c.log; rm -- *.txt; test -f c.log
)
printf 'PASS: F07\n'
