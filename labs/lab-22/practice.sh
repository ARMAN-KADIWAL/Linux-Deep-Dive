#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    printf 'timestamp,load1,memory_available_kb\n' > report.csv; printf '%s,%s,%s\n' "$(date -u +%FT%TZ)" "$(awk '{print $1}' /proc/loadavg)" "$(awk '/^MemAvailable:/{print $2}' /proc/meminfo)" >> report.csv; vmstat 1 2; awk -F, 'NR==2 {if(NF!=3 || $3<=0)exit 1; ok=1} END{if(!ok)exit 1}' report.csv; cat report.csv
)
printf 'PASS: L22\n'
