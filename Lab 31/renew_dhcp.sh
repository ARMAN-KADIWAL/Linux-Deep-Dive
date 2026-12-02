#!/bin/bash
set -euo pipefail
iface=${1:-eth0}
[[ $iface =~ ^[a-zA-Z0-9_][a-zA-Z0-9_.-]{0,14}$ && $iface != lo ]] || exit 2
ip addr show dev "$iface"
printf 'Plan for dedicated DHCP-managed test NIC: dhclient -r %s; dhclient -1 %s; ip addr show dev %s
' "$iface" "$iface" "$iface"
echo 'Review the plan at the VM console; do not release the management lease.'
