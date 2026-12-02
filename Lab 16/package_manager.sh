#!/bin/bash
set -euo pipefail
operation=${1:-}; package=${2:-}; mode=${3:---plan}
[[ $mode == --plan || $mode == --apply ]] || exit 2
case $operation in
    install)
        [[ $package == *.rpm && -f $package ]] || { echo 'Supply a trusted local RPM file' >&2; exit 2; }
        if [[ $mode == --apply ]]; then rpm -K -- "$package"; sudo rpm -ivh -- "$package"; else printf 'Plan: install %s\n' "$package"; fi ;;
    remove)
        [[ $package =~ ^[[:alnum:]][[:alnum:]_.+-]*$ ]] || exit 2
        if [[ $mode == --apply ]]; then sudo rpm -e --test "$package"; sudo rpm -e "$package"; else printf 'Plan: remove %s\n' "$package"; fi ;;
    *) echo "Usage: $0 install|remove package [--apply]" >&2; exit 2 ;;
esac
