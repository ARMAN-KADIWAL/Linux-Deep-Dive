#!/bin/bash
set -euo pipefail
# Rotate copies of inactive sample logs only, never the live Squid log directory.
root=${1:-}; [[ -n $root && -d $root && ! -L $root ]] || exit 2
root=$(realpath "$root")
[[ $root == /tmp/squid-lab-* && $root != /tmp/squid-lab- ]] || exit 2
for name in access cache; do
  file="$root/$name.log"
  [[ -f $file && ! -L $file ]] || exit 1
  archive=$(mktemp "$root/${name}_$(date +%Y%m%d)_XXXXXXXX.gz")
  if gzip -c -- "$file" > "$archive" && gzip -t "$archive"; then
    printf 'Archived sample: %s\n' "$archive"
  else rm -f -- "$archive"; exit 1; fi
done
