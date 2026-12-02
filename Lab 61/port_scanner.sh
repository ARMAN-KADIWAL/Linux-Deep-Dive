#!/bin/bash
set -euo pipefail
# Restrict this exercise to the local test host.
target=${1:-127.0.0.1}; log=${2:-scan_results.txt}
[[ $target == 127.0.0.1 || $target == localhost ]] || exit 2
ss -tuln
nmap -sT -p 22,23,80,443,8080 -- "$target" > "$log"
echo "Scan results: $log"
echo 'Review only: ufw deny 23/tcp on an authorized lab VM'
