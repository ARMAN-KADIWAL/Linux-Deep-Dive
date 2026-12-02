#!/bin/bash
set -euo pipefail
umask 077
scan_dir=${1:-}; log=${2:-}; email=${3:-}
[[ -d $scan_dir && -n $log ]] || { echo 'Usage: daily_clamscan.sh directory new-log [email]' >&2; exit 2; }
[[ -z $email || $email =~ ^[a-zA-Z0-9][a-zA-Z0-9._%+-]*@[a-zA-Z0-9.-]+$ ]] || exit 2
(set -o noclobber; : > "$log") || exit 2
status=0
clamscan -r --infected -- "$scan_dir" > "$log" 2>&1 || status=$?
case $status in
    0) echo 'Scan completed: no detections reported';;
    1) echo 'Scan detected infected files; review local log' >&2
       if [[ -n $email ]]; then printf 'ClamAV reported a detection. Review the local scan log.\n' | mail -s 'ClamAV alert' "$email" || echo 'Mail failed' >&2; fi;;
    *) echo "Scan error (exit $status); review local log" >&2;;
esac
exit "$status"
