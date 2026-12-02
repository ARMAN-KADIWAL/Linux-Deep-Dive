#!/bin/bash
set -euo pipefail
unit=${1:-chrony}; mode=${2:---check}
case "$unit" in chrony|chronyd) ;; *) exit 2;; esac
case "$mode" in
  --check) ;;
  --start) sudo systemctl start "$unit";;
  *) exit 2;;
esac
chronyc waitsync 30 0 0 1
chronyc tracking
chronyc sources -v
printf 'Synchronization check succeeded: %s\n' "$(date -u +%FT%TZ)"
