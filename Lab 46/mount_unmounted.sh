#!/bin/bash
set -euo pipefail
# Inventory only by default; never automatically mount every device.
lsblk --json --list --output PATH,TYPE,FSTYPE,MOUNTPOINTS | python3 -c '
import json, sys
for dev in json.load(sys.stdin)["blockdevices"]:
    if dev["type"] == "part" and dev["fstype"] in ("ext4", "xfs") and not any(dev["mountpoints"] or []):
        print(dev["path"], dev["fstype"])
'
device=${1:-}
if [[ -n $device ]]; then
  [[ $device =~ ^/dev/[a-zA-Z0-9_/-]+$ && -b $device ]] || exit 2
  fs=$(lsblk -dn -o FSTYPE "$device")
  [[ $(lsblk -dn -o TYPE "$device") == part ]] || exit 2
  [[ -z $(lsblk -dn -o MOUNTPOINTS "$device") ]] || exit 2
  case "$fs" in ext4) options=ro,noload;; xfs) options=ro,norecovery;; *) exit 2;; esac
  printf 'Reviewed VM-only plan: mount -t %s -o %s,nodev,nosuid,noexec %s /mnt/mydisk\n' "$fs" "$options" "$device"
fi
