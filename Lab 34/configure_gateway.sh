#!/bin/bash
set -euo pipefail
iface=${1:-eth0}; gateway=${2:-192.168.1.1}; ns=${3:-}
[[ $iface =~ ^[a-zA-Z0-9_][a-zA-Z0-9_.-]{0,14}$ && $iface != lo ]] || exit 2
python3 -c 'import ipaddress,sys; ipaddress.IPv4Address(sys.argv[1])' "$gateway"
if [[ -z $ns ]]; then printf 'Plan: ip route add default via %s dev %s
' "$gateway" "$iface"; exit 0; fi
[[ $ns =~ ^lab-[a-zA-Z0-9_-]+$ ]] || exit 2
sudo ip -n "$ns" link show dev "$iface"
sudo ip -n "$ns" route add default via "$gateway" dev "$iface"
sudo ip -n "$ns" route show default
sudo ip netns exec "$ns" ping -c 4 -W 2 "$gateway"
