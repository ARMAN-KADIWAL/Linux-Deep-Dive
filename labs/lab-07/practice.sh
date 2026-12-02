#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    name=Linux; for i in 1 2 3; do printf '%s %s\n' "$name" "$i"; done > report; if test "$(wc -l < report)" -eq 3; then printf 'OK\n'; else exit 1; fi; apt-get -s upgrade > update-plan; test -s update-plan
)
printf 'PASS: L07\n'
