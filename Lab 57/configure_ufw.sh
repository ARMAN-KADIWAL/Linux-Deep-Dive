#!/bin/bash
set -euo pipefail
client=${1:-192.0.2.0/24}
python3 -c 'import ipaddress,sys; n=ipaddress.IPv4Network(sys.argv[1]); assert n.prefixlen >= 24' "$client"
printf 'Review on isolated VM console:\nufw status verbose\n'
for port in 22 80 443; do printf 'ufw allow from %s to any port %s proto tcp\n' "$client" "$port"; done
printf 'ufw default deny incoming\nufw default allow outgoing\nufw enable\nufw status verbose\n'
