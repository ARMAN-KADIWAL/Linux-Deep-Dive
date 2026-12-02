#!/bin/bash
set -euo pipefail
iface=${1:-ens33}; address=${2:-192.168.1.100/24}; gateway=${3:-192.168.1.1}; dns=${4:-8.8.8.8}
[[ $iface =~ ^[a-zA-Z0-9_][a-zA-Z0-9_.-]{0,14}$ && $iface != lo ]] || exit 2
python3 - "$address" "$gateway" "$dns" <<'CHECK'
import ipaddress, sys
try:
    interface = ipaddress.IPv4Interface(sys.argv[1])
    gateway = ipaddress.IPv4Address(sys.argv[2])
    ipaddress.IPv4Address(sys.argv[3])
    assert gateway in interface.network and gateway != interface.ip
    assert gateway not in (interface.network.network_address, interface.network.broadcast_address)
    assert interface.ip not in (interface.network.network_address, interface.network.broadcast_address)
except (ValueError, AssertionError):
    sys.exit('Invalid static IPv4 configuration')
CHECK
cat <<EOF
network:
  version: 2
  renderer: networkd
  ethernets:
    "$iface":
      dhcp4: false
      addresses: [$address]
      routes:
        - to: default
          via: $gateway
      nameservers:
        addresses: [$dns]
EOF
