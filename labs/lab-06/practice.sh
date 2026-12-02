#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    touch item; chmod 640 item; chmod u+x item; chmod o-r item; chown "$(id -u)" item; chgrp "$(id -g)" item; test "$(stat -c %a item)" = 740; id; ls -l item
)
printf 'PASS: L06\n'
