#!/bin/bash
set -euo pipefail
file=${1:-/proc/net/bonding/bond0}; samples=${2:-0}; interval=${3:-10}
[[ $samples =~ ^[0-9]{1,6}$ && $interval =~ ^[0-9]{1,5}$ ]] || exit 2
samples=$((10#$samples)); interval=$((10#$interval))
previous=''; count=0
while ((samples==0 || count<samples)); do
  active=$(awk -F ': ' '/^Currently Active Slave:/ {print $2; exit}' "$file")
  [[ -n $active ]] || exit 1
  if [[ $active != "$previous" ]]; then printf '%s active=%s previous=%s\n' "$(date -u +%FT%TZ)" "$active" "${previous:-unknown}"; previous=$active; fi
  count=$((count+1))
  if ((samples==0 || count<samples)); then sleep "$interval"; fi
done
