#!/bin/bash
set -euo pipefail
user=${1:-}; host=${2:-}; source=${3:-}; destination=${4:-}
[[ $user =~ ^[a-zA-Z_][a-zA-Z0-9_-]*$ && $host =~ ^[a-zA-Z0-9][a-zA-Z0-9.-]*$ && -d $source && $destination =~ ^/[a-zA-Z0-9_./-]+$ ]] || { echo 'Usage: transfer_script.sh user host source-directory /remote/directory' >&2; exit 2; }
log=${LOG_FILE:-file_transfer.log}
log_message() { printf '%s - %s\n' "$(date '+%F %T')" "$*" >> "$log"; }
log_message 'Starting file transfer'
if rsync -avz --progress -e 'ssh -o BatchMode=yes -o StrictHostKeyChecking=yes' -- "${source%/}/" "$user@$host:$destination/" >> "$log" 2>&1; then
    log_message 'Transfer completed successfully'
else
    log_message 'Transfer failed'; exit 1
fi
