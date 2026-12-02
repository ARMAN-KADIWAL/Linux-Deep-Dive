#!/bin/bash
set -euo pipefail
case "${1:---plan}" in
  --plan) echo 'Plan: fresh 512 MiB loop image -> PV -> unique VG -> 128 MiB LV -> ext4 -> temporary mount'; exit 0;;
  --apply) ;;
  *) exit 2;;
esac
(( EUID == 0 )) || exit 1
for cmd in losetup pvcreate vgcreate lvcreate pvs vgs lvs mkfs.ext4 mount umount mountpoint vgremove pvremove; do command -v "$cmd" >/dev/null || { echo "Missing $cmd" >&2; exit 1; }; done
workspace=$(mktemp -d /tmp/linux-lvm.XXXXXXXX)
image="$workspace/disk.img"; target="$workspace/data"; vg="vg_lab_$(basename "$workspace" | cut -d. -f2)"; lv=lv_storage
mkdir "$target"; truncate -s 512M "$image"
loop=$(losetup --find --show "$image")
[[ $loop =~ ^/dev/loop[0-9]+$ ]] || exit 1
# Preserve resources on failure so an administrator can inspect and clean up.
echo "Workspace=$workspace PV=$loop VG=$vg LV=$lv"
pvcreate "$loop"
vgcreate "$vg" "$loop"
lvcreate -L 128M -n "$lv" "$vg"
pvs "$loop"; vgs "$vg"; lvs "$vg/$lv"
mkfs.ext4 "/dev/$vg/$lv"
mount -o nodev,nosuid,noexec "/dev/$vg/$lv" "$target"
printf 'LVM test\n' > "$target/check.txt"
grep -Fx 'LVM test' "$target/check.txt"
df -h "$target"
umount "$target"
vgremove -y "$vg"
pvremove "$loop"
losetup -d "$loop"
echo "Scratch image retained in $workspace"
