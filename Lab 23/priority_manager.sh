#!/bin/bash
set -euo pipefail
ps -eo pid,ni,comm | sed -n '1,5p'
read -r -p 'PID: ' pid
read -r -p 'New nice value (-20 to 19): ' value
[[ $pid =~ ^[1-9][0-9]*$ && $value =~ ^-?(0|[1-9][0-9]?)$ ]] || exit 2
(( value >= -20 && value <= 19 )) || exit 2
[[ $(ps -p "$pid" -o euid= | tr -d ' ') == "$EUID" && $pid != 1 && $pid != $$ && $pid != $PPID ]] || { echo 'Select your own test process' >&2; exit 1; }
renice -n "$value" -p "$pid"
ps -p "$pid" -o pid,ni,comm
