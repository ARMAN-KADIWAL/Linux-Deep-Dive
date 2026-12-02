#!/bin/bash
set -euo pipefail
iface=${1:-ens33}; zone=${2:-lab-private}
[[ $iface =~ ^[a-zA-Z0-9_][a-zA-Z0-9_.-]{0,14}$ && $iface != lo && $zone =~ ^lab-[a-zA-Z0-9_-]+$ ]] || exit 2
printf 'Review only: use an isolated test interface and pre-created zone.\n'
printf 'firewall-cmd --permanent --zone=%s --change-interface=%s\n' "$zone" "$iface"
for service in http https; do printf 'firewall-cmd --permanent --zone=%s --add-service=%s\n' "$zone" "$service"; done
printf 'firewall-cmd --permanent --zone=%s --add-icmp-block=echo-request\n' "$zone"
printf 'firewall-cmd --reload\nfirewall-cmd --zone=%s --list-all\n' "$zone"
