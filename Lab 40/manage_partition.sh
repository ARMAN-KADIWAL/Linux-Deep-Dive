#!/bin/bash
set -euo pipefail
case ${1:---plan} in
    --plan) echo 'Plan: create a 128 MiB scratch image, partition, format, mount, verify, unmount and detach'; exit 0 ;;
    --apply) ;;
    *) exit 2 ;;
esac
((EUID == 0)) || { echo 'Use root in a disposable VM' >&2; exit 1; }
for cmd in parted fdisk losetup mkfs.ext4 mount umount mountpoint findmnt lsblk; do command -v "$cmd" >/dev/null || { echo "Missing $cmd" >&2; exit 1; }; done
workspace=$(mktemp -d)
disk="$workspace/disk.img"; mount_dir="$workspace/mydata"; loop=''
cleanup() {
    if mountpoint -q "$mount_dir"; then umount "$mount_dir" || { echo "Unmount failed; preserve $workspace" >&2; return 1; }; fi
    if [[ -n $loop ]]; then losetup -d "$loop" || { echo "Detach failed; preserve $workspace" >&2; return 1; }; fi
    rm -rf -- "$workspace"
}
trap cleanup EXIT
mkdir "$mount_dir"
truncate -s 128M "$disk"
parted -s "$disk" mklabel gpt mkpart primary ext4 1MiB 65MiB
fdisk -l "$disk"
candidate=$(losetup --find --show --partscan "$disk")
[[ $candidate =~ ^/dev/loop[0-9]+$ ]] || exit 1
loop=$candidate
partition="${loop}p1"
for i in {1..20}; do [[ -b $partition ]] && break; sleep 0.1; done
[[ -b $partition && $(lsblk -no PKNAME "$partition") == "${loop##*/}" ]] || exit 1
mkfs.ext4 "$partition"
mount "$partition" "$mount_dir"
findmnt --target "$mount_dir"
printf 'partition test
' > "$mount_dir/check.txt"
grep -Fx 'partition test' "$mount_dir/check.txt"
df -h "$mount_dir"
