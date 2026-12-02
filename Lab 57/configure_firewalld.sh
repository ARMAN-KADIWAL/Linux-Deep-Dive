#!/bin/bash
set -euo pipefail
zone=${1:-lab-private}
[[ $zone =~ ^lab-[a-zA-Z0-9_-]+$ ]] || exit 2
printf 'Review only; pre-create a dedicated isolated zone: %s\n' "$zone"
for service in ssh http https; do printf 'firewall-cmd --permanent --zone=%s --add-service=%s\n' "$zone" "$service"; done
printf 'firewall-cmd --reload\nfirewall-cmd --zone=%s --list-all\n' "$zone"
