#!/bin/bash
set -euo pipefail
mode=${1:---plan}
[[ $mode == --plan || $mode == --apply ]] || exit 2
packages=(httpd mariadb-server php)
for pkg in "${packages[@]}"; do
    if [[ $mode == --apply ]]; then sudo yum remove "$pkg"; else printf 'Plan: remove %s via YUM\n' "$pkg"; fi
done
