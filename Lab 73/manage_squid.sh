#!/bin/bash
set -euo pipefail
action=${1:-}; name=${2:-}; network=${3:-}
[[ $name =~ ^lab_[a-zA-Z0-9_]+$ ]] || exit 2
case "$action" in
  add) python3 -c 'import ipaddress,sys; n=ipaddress.IPv4Network(sys.argv[1]); assert n.prefixlen>=24 and (n.is_private or n.is_loopback)' "$network"
    printf 'acl %s src %s\nhttp_access allow %s\n' "$name" "$network" "$name";;
  remove) printf 'Review: remove the exact acl %s and http_access allow %s entries\n' "$name" "$name";;
  *) exit 2;;
esac
