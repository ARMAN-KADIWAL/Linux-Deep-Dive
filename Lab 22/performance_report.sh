#!/bin/bash
set -euo pipefail
export LC_ALL=C
samples=${1:-6}; interval=${2:-5}
[[ $samples =~ ^[1-9][0-9]*$ && $interval =~ ^[0-9]+([.][0-9]+)?$ ]] || exit 2
output=${3:-system_report_$(date +%Y%m%d_%H%M%S).csv}
read_cpu() { awk '/^cpu / {t=0; for(i=2;i<=9;i++)t+=$i; print t,$5+$6; exit}' /proc/stat; }
printf 'Timestamp,CPU(%%),Memory(%%),Disk(%%),Load1,Load5,Load15\n' > "$output"
for ((i=0;i<samples;i++)); do
    read -r total idle < <(read_cpu)
    sleep "$interval"
    read -r total2 idle2 < <(read_cpu)
    cpu=$(awk -v t="$((total2-total))" -v d="$((idle2-idle))" 'BEGIN {printf "%.2f", (t>0?100*(t-d)/t:0)}')
    mem=$(free -b | awk '/^Mem:/ {printf "%.2f",100*($2-$7)/$2}')
    disk=$(df -P / | awk 'NR==2 {gsub(/%/,"",$5);print $5}')
    read -r l1 l5 l15 _ < /proc/loadavg
    printf '%s,%s,%s,%s,%s,%s,%s\n' "$(date -u +%FT%TZ)" "$cpu" "$mem" "$disk" "$l1" "$l5" "$l15" >> "$output"
done
printf 'Report generated: %s\n' "$output"
