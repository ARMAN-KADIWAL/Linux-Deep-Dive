#!/bin/bash
set -euo pipefail
client=${1:-}; name=${2:-}
[[ $name =~ ^[a-zA-Z0-9][a-zA-Z0-9_-]{0,62}$ ]] || exit 2
python3 - "$client" <<'CHECK'
import ipaddress, sys
ip = ipaddress.IPv4Address(sys.argv[1])
if not ip.is_private or ip.is_unspecified or ip.is_loopback or ip.is_multicast or ip.is_reserved:
    sys.exit('Supply a private client address')
CHECK
cat <<EOF
define host {
    use linux-server
    host_name $name
    alias $name
    address $client
}
define service {
    use generic-service
    host_name $name
    service_description PING
    check_command check_ping!100.0,20%!500.0,60%
}
define service {
    use generic-service
    host_name $name
    service_description Disk Usage
    check_command check_nrpe!check_disk
}
EOF
