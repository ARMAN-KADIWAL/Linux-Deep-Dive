#!/bin/bash
set -euo pipefail
user=${1:-}; key=${2:-}; list=${3:-server_list.txt}; mode=${4:---plan}
[[ $user =~ ^[a-zA-Z_][a-zA-Z0-9_-]*$ && $key == *.pub && -r $key && -r $list ]] || exit 2
[[ $mode == --plan || $mode == --apply ]] || exit 2
ssh-keygen -lf "$key" >/dev/null
status=0; count=0
while IFS= read -r server <&3 || [[ -n $server ]]; do
    [[ -z $server || $server == \#* ]] && continue
    [[ $server =~ ^[a-zA-Z0-9][a-zA-Z0-9.-]*$ ]] || { echo 'Invalid host' >&2; exit 2; }
    count=$((count+1))
    if [[ $mode == --plan ]]; then printf 'Plan: deploy public key to %s@%s\n' "$user" "$server"; continue; fi
    if ssh-copy-id -i "$key" -o StrictHostKeyChecking=yes -o ConnectTimeout=10 "$user@$server" && ssh -n -o BatchMode=yes -o StrictHostKeyChecking=yes -o ConnectTimeout=10 -o IdentitiesOnly=yes -i "${key%.pub}" "$user@$server" true; then
        printf 'Verified key login: %s\n' "$server"
    else
        printf 'Deployment or verification failed: %s\n' "$server" >&2; status=1
    fi
done 3< "$list"
((count > 0)) || { echo 'No authorized hosts listed' >&2; exit 2; }
exit "$status"
