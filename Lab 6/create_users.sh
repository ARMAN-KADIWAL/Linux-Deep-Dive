#!/bin/bash
set -euo pipefail
user=user1
if [[ ${1:-} != --apply ]]; then
  printf 'Plan: useradd -m -s /bin/bash %s; passwd; create private data directory (750).\n' "$user"
  exit 0
fi
((EUID == 0)) || { echo 'Run as root in a disposable VM' >&2; exit 1; }
if getent passwd "$user" >/dev/null; then echo 'User already exists; refusing to modify it' >&2; exit 1; fi
useradd -m -U -s /bin/bash "$user"
passwd "$user"
install -d -m 750 -o "$user" -g "$user" "/home/$user/data"
stat -c '%U:%G %a' "/home/$user/data"
