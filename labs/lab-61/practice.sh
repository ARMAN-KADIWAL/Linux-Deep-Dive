#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    ss -lnt > sockets; head -n 1 sockets | grep -F State; python3 -c 'import socket; s=socket.socket(); s.bind(("127.0.0.1",0)); s.listen(); c=socket.create_connection(s.getsockname()); a,_=s.accept(); c.close(); a.close(); s.close()'
)
printf 'PASS: L61\n'
