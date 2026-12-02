#!/bin/bash
set -euo pipefail
archive=${1:-}; checksum=${2:-}; prefix=${3:-}
[[ -f $archive && $checksum =~ ^[[:xdigit:]]{64}$ && $prefix == /* && ! -e $prefix ]] || {
    echo "Usage: $0 trusted-httpd.tar.gz sha256 absolute-new-install-prefix" >&2; exit 2;
}
archive=$(realpath "$archive")
printf '%s  %s\n' "$checksum" "$archive" | sha256sum -c -
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
tar -xzf "$archive" -C "$workspace" --no-same-owner --no-same-permissions
shopt -s nullglob
sources=("$workspace"/httpd-*/configure)
((${#sources[@]} == 1)) || { echo 'Expected one httpd source directory' >&2; exit 1; }
cd "$(dirname "${sources[0]}")"
./configure --prefix="$prefix"
make
make install
"$prefix/bin/httpd" -v
