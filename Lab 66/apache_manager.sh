#!/bin/bash
set -euo pipefail
action=${1:-status}; mode=${2:---plan}
case "$action" in start|stop|restart|status) ;; *) exit 2;; esac
case "$mode" in --plan|--apply) ;; *) exit 2;; esac
if [[ $action == status ]]; then systemctl status apache2 --no-pager; exit; fi
if [[ $mode == --plan ]]; then printf 'Plan: systemctl %s apache2\n' "$action"; exit 0; fi
[[ -t 0 && -z ${SSH_CONNECTION:-} && -z ${SSH_TTY:-} ]] || exit 1
read -r -p 'Confirm dedicated Apache VM (yes): ' answer
[[ $answer == yes ]] || exit 1
sudo systemctl "$action" apache2
