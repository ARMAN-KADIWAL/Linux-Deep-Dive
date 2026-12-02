#!/bin/bash
set -euo pipefail
umask 077
source_dir=${1:-$HOME/linux-lab54/important_files}
backup_dir=${2:-$HOME/linux-lab54/backups}
[[ -d $source_dir ]] || { echo 'Source missing' >&2; exit 1; }
mkdir -p "$backup_dir"
source_dir=$(realpath "$source_dir"); backup_dir=$(realpath "$backup_dir")
[[ $source_dir != / && $backup_dir != "$source_dir" && $backup_dir != "$source_dir/"* ]] || exit 2
archive=$(mktemp "$backup_dir/backup_$(date -u +%Y%m%d_%H%M%S)_XXXXXXXX.tar.gz")
trap 'rm -f -- "$archive"' EXIT
tar -czf "$archive" -C "$source_dir" .
tar -tzf "$archive" >/dev/null
trap - EXIT
printf 'Backup: %s\n' "$archive"
