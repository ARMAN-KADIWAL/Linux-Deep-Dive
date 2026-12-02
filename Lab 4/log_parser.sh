#!/bin/bash
set -euo pipefail
log=${1:-system.log}
printf 'Errors and Warnings in %s:\n' "$log"
status=0
grep -E 'ERROR|WARNING' -- "$log" || status=$?
((status <= 1)) || exit "$status"
