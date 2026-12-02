#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    printf 'INFO start\nERROR disk\nINFO done\nERROR network\n' > app.log; cat app.log; grep '^ERROR' app.log > errors; test "$(wc -l < errors)" -eq 2; awk '{print $2}' errors | grep -Fx disk; sed 's/ERROR/WARN/' errors > report; grep -Fx 'WARN network' report
)
printf 'PASS: L04\n'
