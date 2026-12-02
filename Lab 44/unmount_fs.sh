#!/bin/bash
set -euo pipefail
workspace=${1:-}; mode=${2:---plan}
[[ $workspace =~ ^/tmp/linux-mount\.[a-zA-Z0-9]{8}$ && -d $workspace && ! -L $workspace && -d $workspace/data && ! -L $workspace/data ]] || { echo 'Supply the workspace created by mount_fs.sh' >&2; exit 2; }
case "$mode" in
  --plan) printf 'Plan: unmount %s/data\n' "$workspace"; exit 0;;
  --apply) ;;
  *) exit 2;;
esac
(( EUID == 0 )) || exit 1
[[ $(stat -c '%u:%a' "$workspace") == 0:700 ]] || exit 1
source=$(findmnt -n -o SOURCE --mountpoint "$workspace/data")
[[ $source =~ ^/dev/loop[0-9]+$ ]] || exit 1
backing=$(losetup -n -O BACK-FILE "$source")
[[ $backing == "$workspace/disk.img" ]] || exit 1
umount "$workspace/data"
echo "Unmounted; image retained in $workspace"
