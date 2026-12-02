#!/bin/bash
set -euo pipefail
threshold=${1:-100}
[[ $threshold =~ ^[1-9][0-9]{0,5}$ ]] || exit 2
# Input: one IPv4 peer address per line from an authorized test fixture.
python3 -c 'import sys,ipaddress,collections
counts=collections.Counter()
for line in sys.stdin:
    try: ip=ipaddress.IPv4Address(line.strip())
    except ValueError: continue
    if not (ip.is_loopback or ip.is_unspecified or ip.is_multicast): counts[str(ip)]+=1
for ip,n in sorted(counts.items()):
    if n>int(sys.argv[1]): print(f"Review {ip}: {n} connections; no rule applied")' "$threshold"
