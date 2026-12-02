#!/bin/bash
set -euo pipefail
name=${1:-}
[[ $name =~ ^[[:alnum:]_-]+$ && ${#name} -le 15 && $name != -* ]] || { echo 'Supply an exact process name (max 15 characters)' >&2; exit 2; }
pgrep -a -u "$EUID" -x -- "$name" || { echo 'No matching process'; exit 1; }
read -r -p 'Select one PID (0 to cancel): ' pid
[[ $pid =~ ^[1-9][0-9]*$ ]] || { [[ $pid == 0 ]] && exit 0; exit 2; }
[[ $pid != 1 && $pid != $$ && $pid != $PPID ]] || exit 2
pgrep -u "$EUID" -x -- "$name" | grep -Fx "$pid" >/dev/null || { echo 'PID not in matching set' >&2; exit 1; }
read -r -p "Send TERM to PID $pid? (y/n) " answer
[[ $answer == y ]] || { echo 'Cancelled'; exit 0; }
pgrep -u "$EUID" -x -- "$name" | grep -Fx "$pid" >/dev/null || exit 1
kill -TERM "$pid"
echo "TERM sent to $pid"
