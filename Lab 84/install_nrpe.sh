#!/bin/bash
set -euo pipefail
server=${1:-}; os=${2:-$(. /etc/os-release; echo "$ID")}
python3 - "$server" <<'CHECK'
import ipaddress, sys
ip = ipaddress.IPv4Address(sys.argv[1])
if not ip.is_private or ip.is_unspecified or ip.is_loopback or ip.is_multicast or ip.is_reserved:
    sys.exit('Supply the private monitoring server address')
CHECK
case "$os" in
  ubuntu|debian) echo 'Review: apt install monitoring-plugins nagios-nrpe-server' >&2;;
  rhel|centos|rocky|almalinux) echo 'Review: dnf install nrpe nagios-plugins-all from trusted repositories' >&2;;
  *) exit 2;;
esac
printf 'allowed_hosts=127.0.0.1,%s\ndont_blame_nrpe=0\n' "$server"
