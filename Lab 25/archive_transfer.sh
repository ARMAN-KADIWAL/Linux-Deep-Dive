#!/bin/bash
set -euo pipefail
user=${1:-}; host=${2:-}; source=${3:-}; destination=${4:-}
[[ $user =~ ^[a-zA-Z_][a-zA-Z0-9_-]*$ && $host =~ ^[a-zA-Z0-9][a-zA-Z0-9.-]*$ && -d $source && $destination =~ ^/[a-zA-Z0-9_./-]+$ ]] || exit 2
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
name="lab-$(date +%Y%m%d%H%M%S)-$$.tar.gz"
tar -czf "$workspace/$name" -C "$source" .
local_sum=$(sha256sum "$workspace/$name" | awk '{print $1}')
remote="$user@$host"
scp -o BatchMode=yes -o StrictHostKeyChecking=yes "$workspace/$name" "$remote:${destination%/}/$name"
remote_sum=$(ssh -o BatchMode=yes -o StrictHostKeyChecking=yes "$remote" "sha256sum -- '${destination%/}/$name'" | awk '{print $1}')
[[ $local_sum == "$remote_sum" ]] || { echo 'Checksum mismatch' >&2; exit 1; }
printf 'Verified archive: %s\n' "$name"
