#!/bin/bash
set -euo pipefail
port=${1:-2222}; cidr=${2:-192.0.2.0/24}
[[ $port =~ ^[1-9][0-9]{0,4}$ ]] && ((port <= 65535)) || exit 2
python3 -c 'import ipaddress,sys; ipaddress.IPv4Network(sys.argv[1], strict=True)' "$cidr"
printf 'Port %s\nPermitRootLogin no\nPasswordAuthentication no\nPubkeyAuthentication yes\nX11Forwarding no\n' "$port"
printf 'Review only: ufw allow from %s to any port %s proto tcp\n' "$cidr" "$port" >&2
