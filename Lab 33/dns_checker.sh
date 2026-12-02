#!/bin/bash
set -euo pipefail
config=${1:-/etc/resolv.conf}; domain=${2:-example.com}
[[ $domain =~ ^[a-zA-Z0-9][a-zA-Z0-9.-]*$ ]] || exit 2
servers=$(awk '$1=="nameserver" && NF>=2 {print $2}' "$config")
[[ -n $servers ]] || { echo 'No nameserver entries' >&2; exit 1; }
printf 'Configured DNS servers:
%s
' "$servers"
if ! answer=$(dig +time=2 +tries=1 +short "$domain" A); then echo 'DNS query failed' >&2; exit 1; fi
if ! grep -Eq '^([0-9]{1,3}\.){3}[0-9]{1,3}$' <<< "$answer"; then echo 'No IPv4 answer' >&2; exit 1; fi
printf 'DNS resolution successful:
%s
' "$answer"
