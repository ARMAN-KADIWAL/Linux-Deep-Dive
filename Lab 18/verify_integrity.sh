#!/bin/bash
set -euo pipefail
packages=("$@")
((${#packages[@]})) || packages=(bash httpd nginx)
status=0
for pkg in "${packages[@]}"; do
    [[ $pkg =~ ^[[:alnum:]][[:alnum:]_.+-]*$ ]] || exit 2
    printf 'Verifying %s...\n' "$pkg"
    if ! rpm -V "$pkg"; then status=1; fi
done
exit "$status"
