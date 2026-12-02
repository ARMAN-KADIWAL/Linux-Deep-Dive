#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    touch note; chown "$(id -u)" note; chgrp "$(id -g)" note; test "$(stat -c %u:%g note)" = "$(id -u):$(id -g)"; ls -l note
)
printf 'PASS: F06\n'
