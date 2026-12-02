#!/bin/bash
set -euo pipefail
iface=${1:-eth0}; ns=${2:-}
[[ $iface =~ ^[a-zA-Z0-9_][a-zA-Z0-9_.-]{0,12}$ && $iface != lo ]] || exit 2
if [[ -n $ns ]]; then [[ $ns =~ ^lab-[a-zA-Z0-9_-]+$ ]] || exit 2; fi
for i in 1 2 3; do
    address="192.168.1.$((99+i))/24"; label="$iface:$i"
    if [[ -z $ns ]]; then printf 'Plan: ip addr add %s dev %s label %s
' "$address" "$iface" "$label"; continue; fi
    sudo ip -n "$ns" addr add "$address" dev "$iface" label "$label"
    sudo ip -n "$ns" -o -4 addr show dev "$iface" label "$label"
done
