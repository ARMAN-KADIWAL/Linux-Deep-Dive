#!/bin/bash
set -euo pipefail
# Use only fixtures owned by this run, never the shared /tmp or /var/log.
workspace=$(mktemp -d)
mkdir "$workspace/temp" "$workspace/logs" "$workspace/backup"
printf 'temporary fixture\n' > "$workspace/temp/example.tmp"
printf 'INFO lab event\n' > "$workspace/logs/syslog"
echo "Workspace: $workspace"
clean_temp_files() { rm -f -- "$workspace/temp/example.tmp"; echo 'Sample temporary file cleaned'; }
monitor_processes() { ps -eo pid,pcpu,pmem,comm --sort=-pcpu | sed -n '1,10p'; }
backup_logs() { cp -- "$workspace/logs/syslog" "$workspace/backup/"; cmp "$workspace/logs/syslog" "$workspace/backup/syslog"; echo 'Sample log backed up'; }
while true; do
    echo '1. Clean Temp Files | 2. Monitor Processes | 3. Backup Logs | 4. Exit'
    IFS= read -r choice || break
    case $choice in
        1) clean_temp_files ;;
        2) monitor_processes ;;
        3) backup_logs ;;
        4) break ;;
        *) echo 'Invalid option' ;;
    esac
done
echo "Inspect results in $workspace"
