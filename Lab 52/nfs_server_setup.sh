#!/bin/bash
set -euo pipefail
client=${1:-}
python3 - "$client" <<'CHECK'
import ipaddress, sys
ip = ipaddress.IPv4Address(sys.argv[1])
if ip.is_unspecified or ip.is_multicast or ip.is_loopback or ip.is_reserved or int(ip)==0xffffffff:
    sys.exit('Supply one authorized client IPv4 address')
CHECK
# Output candidate only; do not append to live /etc/exports.
printf '/mnt/nfs_share %s(rw,sync,no_subtree_check,root_squash)\n' "$client"
