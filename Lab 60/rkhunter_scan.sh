#!/bin/bash
set -euo pipefail
umask 077
log=${1:-}; email=${2:-}
[[ -n $log && ( -z $email || $email =~ ^[a-zA-Z0-9][a-zA-Z0-9._%+-]*@[a-zA-Z0-9.-]+$ ) ]] || exit 2
(set -o noclobber; : > "$log") || exit 2
status=0
rkhunter --check --sk --rwo > "$log" 2>&1 || status=$?
if grep -qi 'warning' "$log"; then
    echo 'Warnings reported; investigate locally' >&2
    if [[ -n $email ]]; then printf 'rkhunter reported warnings. Review the local scan log.\n' | mail -s 'rkhunter alert' "$email" || echo 'Mail failed' >&2; fi
    ((status != 0)) || status=1
elif ((status != 0)); then
    echo "Scan returned $status; review local log" >&2
else
    echo 'Scan completed without reported warnings; not proof of absence of compromise'
fi
exit "$status"
