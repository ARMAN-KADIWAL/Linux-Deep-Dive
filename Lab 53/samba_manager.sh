#!/bin/bash
set -euo pipefail
action=${1:-status}; mode=${2:---plan}
[[ $mode == --plan || $mode == --apply ]] || exit 2
case $action in
    status) systemctl is-active smbd ;;
    start|stop)
        if [[ $mode == --plan ]]; then printf 'Plan: systemctl %s smbd nmbd\n' "$action"; exit 0; fi
        [[ -t 0 && -z ${SSH_CONNECTION:-} && -z ${SSH_TTY:-} ]] || { echo 'Use a disposable VM console' >&2; exit 1; }
        read -r -p 'Confirm isolated Samba VM (yes): ' answer
        [[ $answer == yes ]] || exit 1
        sudo systemctl "$action" smbd nmbd
        systemctl show -p ActiveState smbd nmbd ;;
    *) exit 2;;
esac
