#!/bin/bash
set -euo pipefail
case "${1:---plan}" in
  --plan) echo 'Plan: create a 6 GiB scratch disk image and a 5 GiB partition'; exit 0 ;;
  --apply) ;;
  *) exit 2 ;;
esac
command -v fdisk >/dev/null || { echo 'fdisk required' >&2; exit 1; }
workspace=$(mktemp -d)
image="$workspace/disk.img"
truncate -s 6G "$image"
printf 'o\nn\np\n1\n\n+5G\nw\n' | fdisk "$image"
fdisk -l "$image"
printf 'Inspect scratch image: %s\n' "$image"
