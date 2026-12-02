#!/bin/bash
set -euo pipefail
port=${1:-5666}
[[ $port =~ ^[1-9][0-9]{0,4}$ ]] && ((port <= 65535)) || exit 2
if ! pgrep -x nrpe >/dev/null; then echo 'NRPE process not found'; exit 1; fi
echo 'NRPE process found'
if nc -z -w 2 127.0.0.1 "$port"; then
    echo "Local TCP port $port accessible; protocol check still required"
else echo "Local TCP port $port unavailable"; exit 1; fi
