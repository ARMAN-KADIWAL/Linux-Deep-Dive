#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    getent hosts localhost; grep -E '^nameserver[[:space:]]' /etc/resolv.conf; python3 -c 'import socket; assert socket.gethostbyname("localhost")=="127.0.0.1"'
)
printf 'PASS: L33\n'
