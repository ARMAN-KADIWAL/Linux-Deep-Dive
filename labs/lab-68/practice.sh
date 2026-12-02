#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    openssl req -x509 -newkey rsa:2048 -nodes -days 2 -subj /CN=localhost -addext subjectAltName=DNS:localhost -keyout key.pem -out cert.pem >/dev/null 2>&1; chmod 600 key.pem; openssl x509 -in cert.pem -noout -subject -checkend 3600; openssl verify -CAfile cert.pem cert.pem
)
printf 'PASS: L68\n'
