#!/bin/bash
set -euo pipefail
iface=${1:-eth0}; mode=${2:---plan}
[[ $iface =~ ^[a-zA-Z0-9_][a-zA-Z0-9_.-]{0,14}$ && $iface != lo ]] || exit 2
config="$(dirname "$0")/dhcpd.conf"
case $mode in
    --plan) printf 'Candidate: %s; INTERFACESv4="%s"\n' "$config" "$iface"; cat "$config";;
    --validate) dhcpd -t -cf "$config";;
    *) exit 2;;
esac
# Never start a DHCP server automatically on the host network.
