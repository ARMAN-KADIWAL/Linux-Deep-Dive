#!/bin/bash
set -euo pipefail
LOG_FILE=${1:-/var/log/syslog}
[[ -r $LOG_FILE ]] || { echo "Cannot read $LOG_FILE" >&2; exit 1; }
ERROR_KEYWORDS=(error failed warning)
for keyword in "${ERROR_KEYWORDS[@]}"; do
  printf '=== %s ===\n' "$keyword"
  status=0
  grep -i -- "$keyword" "$LOG_FILE" || status=$?
  ((status <= 1)) || exit "$status"
done
