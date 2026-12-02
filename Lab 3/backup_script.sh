#!/bin/bash
set -euo pipefail
shopt -s nullglob
files=(*.txt *.log)
((${#files[@]})) || { echo 'No .txt or .log files to back up' >&2; exit 1; }
mkdir -p backups
archive="backups/backup_$(date +%Y%m%d_%H%M%S).tar.gz"
tar -czf "$archive" -- "${files[@]}"
printf 'Backup completed: %s\n' "$archive"
