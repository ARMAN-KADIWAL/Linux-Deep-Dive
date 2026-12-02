#!/bin/bash
set -euo pipefail
NEW_HOSTNAME=lab-machine
if [[ ${1:-} != --apply ]]; then echo "Plan: hostnamectl set-hostname $NEW_HOSTNAME"; exit 0; fi
((EUID == 0)) || { echo 'Requires root on a disposable systemd VM' >&2; exit 1; }
hostnamectl set-hostname "$NEW_HOSTNAME"
hostnamectl --static
