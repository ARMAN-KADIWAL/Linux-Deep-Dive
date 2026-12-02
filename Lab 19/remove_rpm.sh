#!/bin/bash
set -euo pipefail
mode=${1:---plan}
[[ $mode == --plan || $mode == --apply ]] || exit 2
packages=(vim-enhanced nano)
for pkg in "${packages[@]}"; do
    if [[ $mode == --apply ]]; then sudo rpm -e --test "$pkg"; sudo rpm -e "$pkg"; else printf 'Plan: remove %s via RPM\n' "$pkg"; fi
done
