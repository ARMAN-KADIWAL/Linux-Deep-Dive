#!/bin/bash
set -euo pipefail
before=${1:-}; after=${2:-}
[[ -r $before && -r $after ]] || exit 2
active() { awk -F ': ' '/^Currently Active Slave:/ {print $2; exit}' "$1"; }
a=$(active "$before"); b=$(active "$after")
[[ -n $a && -n $b && $a != None && $b != None ]] || exit 1
printf 'Before: %s\nAfter: %s\n' "$a" "$b"
[[ $a != "$b" ]] || { echo 'No active-interface change observed'; exit 1; }
echo 'Active interface changed; verify connectivity separately.'
