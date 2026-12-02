#!/bin/bash
set -euo pipefail
umask 077
out=${1:-}; name=${2:-localhost}
[[ -n $out && ! -e $out && ! -L $out && $name =~ ^[a-zA-Z0-9][a-zA-Z0-9.-]*$ ]] || exit 2
mkdir -m 700 -- "$out"
openssl req -x509 -nodes -days 365 -newkey rsa:2048 -keyout "$out/apache.key" -out "$out/apache.crt" -subj "/CN=$name" -addext "subjectAltName=DNS:$name"
openssl verify -CAfile "$out/apache.crt" -verify_hostname "$name" "$out/apache.crt"
