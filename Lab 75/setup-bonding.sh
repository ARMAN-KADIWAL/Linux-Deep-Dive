#!/bin/bash
set -euo pipefail
first=${1:-eth0}; second=${2:-eth1}
for nic in "$first" "$second"; do [[ $nic =~ ^[a-zA-Z0-9_][a-zA-Z0-9_.-]{0,14}$ && $nic != lo ]] || exit 2; done
[[ $first != "$second" ]] || exit 2
printf 'Review isolated NICs only:\nip link add bond0 type bond mode active-backup miimon 100\n'
for nic in "$first" "$second"; do printf 'ip link set %s down\nip link set %s master bond0\nip link set %s up\n' "$nic" "$nic" "$nic"; done
printf 'ip link set bond0 up\nip addr add 192.168.1.100/24 dev bond0\n'
