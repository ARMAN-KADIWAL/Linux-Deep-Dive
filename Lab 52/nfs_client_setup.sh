#!/bin/bash
set -euo pipefail
server=${1:-}
python3 -c 'import ipaddress,sys; ipaddress.IPv4Address(sys.argv[1])' "$server"
printf '%s:/mnt/nfs_share /mnt/client_share nfs defaults,nofail,_netdev,nodev,nosuid,noexec 0 0\n' "$server"
printf 'Review only: mount -t nfs -o nodev,nosuid,noexec %s:/mnt/nfs_share /mnt/client_share\n' "$server" >&2
