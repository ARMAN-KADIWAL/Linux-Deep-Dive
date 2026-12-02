#!/bin/bash
set -euo pipefail
iface=${1:-eth0}
[[ $iface =~ ^[a-zA-Z0-9_][a-zA-Z0-9_.-]{0,14}$ && $iface != lo ]] || exit 2
state=$(ip -o link show dev "$iface")
flags=${state#*<}; flags=${flags%%>*}
if [[ ,$flags, == *,UP,* ]]; then action=ifdown; else action=ifup; fi
printf 'Plan: %s %s (dedicated ifupdown test NIC only)
' "$action" "$iface"
