#!/bin/bash
set -euo pipefail
USERNAME=testuser
if [[ ${1:-} != --apply ]]; then echo "Plan: useradd -m $USERNAME"; exit 0; fi
((EUID == 0)) || { echo 'Requires root on a disposable VM' >&2; exit 1; }
if getent passwd "$USERNAME" >/dev/null; then echo 'User exists' >&2; exit 1; fi
useradd -m "$USERNAME"
id "$USERNAME"
