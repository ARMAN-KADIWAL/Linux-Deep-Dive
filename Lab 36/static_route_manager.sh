#!/bin/bash
set -euo pipefail
ns=${1:-}
declare -A routes=([192.168.2.0/24]=192.168.1.1 [10.0.0.0/8]=192.168.1.2)
if [[ -n $ns ]]; then [[ $ns =~ ^lab-[a-zA-Z0-9_-]+$ ]] || exit 2; fi
for dest in 192.168.2.0/24 10.0.0.0/8; do
    gateway=${routes[$dest]}
    if [[ -z $ns ]]; then printf 'Plan: ip route add %s via %s
' "$dest" "$gateway"; continue; fi
    existing=$(sudo ip -n "$ns" route show exact "$dest")
    if [[ -n $existing ]]; then printf 'Existing route, not replaced: %s
' "$existing"; continue; fi
    sudo ip -n "$ns" route add "$dest" via "$gateway"
done
if [[ -n $ns ]]; then sudo ip -n "$ns" route show; fi
