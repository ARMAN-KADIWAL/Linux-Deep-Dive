#!/bin/bash
set -euo pipefail
umask 077
folder=${1:-}; log=${2:-}
[[ -d $folder && -n $log && $(realpath "$folder") != / ]] || exit 2
(set -o noclobber; : > "$log") || exit 2
status=0
clamscan -r --infected -- "$folder" > "$log" 2>&1 || status=$?
echo "ClamAV exit status: $status; review $log"
exit "$status"
