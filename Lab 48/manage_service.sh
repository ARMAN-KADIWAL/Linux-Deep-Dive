#!/bin/bash
set -euo pipefail
unit=${1:-}; action=${2:-}; mode=${3:---plan}
[[ $unit =~ ^[a-zA-Z0-9][a-zA-Z0-9_.@-]*$ ]] || exit 2
case "$action" in start|stop) ;; *) exit 2;; esac
case "$mode" in
  --plan) printf 'Plan: systemctl %s %s\n' "$action" "$unit";;
  --apply)
    [[ $unit =~ ^lab-[a-zA-Z0-9_-]+\.service$ ]] || { echo 'Apply restricted to dedicated lab services' >&2; exit 2; }
    sudo systemctl "$action" "$unit"
    systemctl show -p ActiveState "$unit";;
  *) exit 2;;
esac
