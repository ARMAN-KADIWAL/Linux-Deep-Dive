#!/bin/bash
set -euo pipefail
printf '=== Available disks and partitions ===
'
lsblk -o NAME,TYPE,SIZE,FSTYPE,PTTYPE,MOUNTPOINTS
if command -v fdisk >/dev/null; then
    while read -r disk type; do
        [[ $type == disk && -b $disk ]] || continue
        if ! fdisk -l "$disk"; then printf 'Cannot inspect %s with fdisk
' "$disk" >&2; fi
    done < <(lsblk -dnpo NAME,TYPE)
else
    echo 'fdisk unavailable; lsblk inventory only'
fi
printf '=== Free Space ===
'
df -h --output=source,size,used,avail,pcent
