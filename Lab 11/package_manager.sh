#!/bin/bash
set -euo pipefail
mode=${1:---plan}
[[ $mode == --plan || $mode == --apply ]] || exit 2
read -r -p 'Package to install: ' package
[[ $package =~ ^[[:alnum:]][[:alnum:]_.+-]*$ ]] || { echo 'Invalid package' >&2; exit 2; }
if [[ $mode == --plan ]]; then
    printf 'Plan: yum update; yum install %s; rpm -q %s\n' "$package" "$package"
    exit 0
fi
sudo yum update
sudo yum install "$package"
rpm -q "$package"
