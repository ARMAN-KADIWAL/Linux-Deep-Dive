#!/bin/bash
set -euo pipefail
hosts=("$@")
((${#hosts[@]})) || hosts=(8.8.8.8 google.com localhost)
status=0
for host in "${hosts[@]}"; do
    [[ $host =~ ^[a-zA-Z0-9][a-zA-Z0-9.:-]*$ ]] || exit 2
    if ping -c 2 -W 2 "$host" >/dev/null 2>&1; then
        printf '%s is reachable by ICMP.
' "$host"
    else
        printf '%s: ICMP check failed or unavailable.
' "$host"
        status=1
    fi
done
exit "$status"
