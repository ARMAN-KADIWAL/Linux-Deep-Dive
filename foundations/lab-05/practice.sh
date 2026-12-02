#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    touch note; chmod 640 note; test "$(stat -c %a note)" = 640; chmod u+x note; test "$(stat -c %a note)" = 740; ls -l note
)
printf 'PASS: F05\n'
