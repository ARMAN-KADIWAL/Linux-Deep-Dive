#!/bin/bash
set -euo pipefail
root=${1:-}; port=${2:-8080}
[[ -d $root && $port =~ ^[1-9][0-9]{0,4}$ ]] && ((port<=65535)) || exit 2
[[ ! -e $root/index.html && ! -L $root/index.html ]] || exit 2
install -m 644 "$(dirname "$0")/index.html" "$root/index.html"
curl --fail --silent --show-error --max-time 5 "http://127.0.0.1:$port/" | grep -F 'Hello, Apache Server!'
