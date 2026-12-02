#!/bin/bash
set -euo pipefail
log=${1:-/var/log/nagios/nagios.log}; nrpe=${2:-nrpe}; nagios=${3:-nagios}
case "$nrpe" in nrpe|nagios-nrpe-server) ;; *) exit 2;; esac
case "$nagios" in nagios|nagios4) ;; *) exit 2;; esac
for unit in "$nagios" "$nrpe"; do
    if ! systemctl is-active --quiet "$unit"; then echo "ERROR: $unit not active"; exit 1; fi
done
if ! recent=$(tail -n 50 -- "$log"); then echo 'ERROR: cannot read log'; exit 1; fi
status=0
matches=$(grep -E 'CRITICAL|WARNING|UNKNOWN' <<< "$recent") || status=$?
if ((status == 0)); then printf 'Recent log events require review:\n%s\n' "$matches"; exit 1; fi
((status == 1)) || exit 1
echo 'Services active; no matching states in last 50 log lines (not proof of full health)'
