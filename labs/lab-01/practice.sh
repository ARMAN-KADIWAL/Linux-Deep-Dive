#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    mkdir -p work/child; touch work/.hidden work/child/item; cd work; ls -a | grep -Fx .hidden; ls -l; cd child; pwd; rm item; test ! -e item; cd ..; rmdir child
)
printf 'PASS: L01\n'
