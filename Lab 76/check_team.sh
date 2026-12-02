#!/bin/bash
set -euo pipefail
team=${1:-team0}; first=${2:-eth0}; second=${3:-eth1}
for nic in "$team" "$first" "$second"; do [[ $nic =~ ^[a-zA-Z0-9_][a-zA-Z0-9_.-]{0,14}$ ]] || exit 2; done
teamdctl "$team" state
ip link show dev "$first"
ip link show dev "$second"
