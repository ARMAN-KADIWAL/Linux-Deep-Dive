#!/bin/bash
set -euo pipefail
umask 077
log=${1:-}
[[ -n $log ]] || exit 2
(set -o noclobber; : > "$log") || exit 2
rkhunter --check --sk --rwo > "$log" 2>&1
