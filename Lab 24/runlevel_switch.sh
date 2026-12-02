#!/bin/bash
set -euo pipefail
hour=${2:-$(date +%H)}
[[ $hour =~ ^[0-9]{1,2}$ ]] || exit 2
hour=$((10#$hour))
((hour <= 23)) || exit 2
if ((hour >= 22 || hour < 6)); then target=multi-user.target; else target=graphical.target; fi
case ${1:---plan} in
    --plan) printf 'Plan: systemctl isolate %s\n' "$target" ;;
    --apply)
        [[ -t 0 && -t 1 && -z ${SSH_CONNECTION:-} && -z ${SSH_TTY:-} ]] || { echo 'Use a disposable VM console' >&2; exit 1; }
        read -r -p "Type ISOLATE to switch to $target: " confirm
        [[ $confirm == ISOLATE ]] || exit 1
        sudo systemctl isolate "$target" ;;
    *) exit 2 ;;
esac
