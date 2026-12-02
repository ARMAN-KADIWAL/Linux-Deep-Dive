#!/bin/bash
set -euo pipefail
if [[ ${1:-} != --apply ]]; then apt-get -s upgrade; exit 0; fi
((EUID == 0)) || { echo 'Requires root on a disposable Debian/Ubuntu VM' >&2; exit 1; }
apt-get update
apt-get upgrade
