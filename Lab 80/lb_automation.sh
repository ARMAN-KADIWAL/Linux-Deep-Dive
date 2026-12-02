#!/bin/bash
set -euo pipefail
first=${1:-127.0.0.1:8081}; second=${2:-127.0.0.1:8082}; port=${3:-8080}
python3 - "$first" "$second" "$port" <<'CHECK'
import ipaddress,sys
for endpoint in sys.argv[1:3]:
    host,port=endpoint.rsplit(':',1)
    ip=ipaddress.IPv4Address(host)
    if not (ip.is_private or ip.is_loopback) or not 1<=int(port)<=65535: sys.exit(2)
if sys.argv[1]==sys.argv[2] or not 1<=int(sys.argv[3])<=65535: sys.exit(2)
CHECK
cat <<EOF
defaults
    mode http
    timeout connect 5s
    timeout client 50s
    timeout server 50s
frontend http_front
    bind 127.0.0.1:$port
    default_backend http_back
backend http_back
    balance roundrobin
    option httpchk GET /
    server backend1 $first check
    server backend2 $second check
EOF
