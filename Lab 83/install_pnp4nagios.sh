#!/bin/bash
set -euo pipefail
archive=${1:-}; checksum=${2:-}
if [[ -z $archive ]]; then
  echo 'Plan: verify PNP4Nagios compatibility, install web/PHP/RRDtool dependencies, build trusted source, review perfdata configuration.'
  exit 0
fi
[[ -f $archive && $checksum =~ ^[[:xdigit:]]{64}$ ]] || exit 2
printf '%s  %s\n' "$checksum" "$archive" | sha256sum -c -
echo 'Archive digest matches; verify publisher authenticity and review the source before building on the dedicated VM.'
