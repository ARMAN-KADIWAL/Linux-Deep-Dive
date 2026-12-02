#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    printf 'INFO boot\nERROR disk\nINFO stop\n' > app.log; tail -n 2 app.log; grep '^ERROR' app.log > error-report; grep -Fx 'ERROR disk' error-report; printf '%s {\n  size 1\n  rotate 2\n  missingok\n}\n' "$PWD/app.log" > logrotate.conf; logrotate -s "$PWD/state" -f logrotate.conf; test -f app.log.1; grep -Fx 'ERROR disk' app.log.1
)
printf 'PASS: L05\n'
