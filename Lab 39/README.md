# Lab 39 — Understanding Partitions

Source: Lab 39.pdf; all pages reviewed from the private course folder. Independent source-based code with documented adaptations.

## Files

- [partition_info.sh](partition_info.sh)

## Run and verify

Run `bash partition_info.sh`. Compare MBR/GPT concepts, `lsblk` and `df`; the script uses fdisk -l only on visible block disks if available. In a VM inspect a known test disk with fdisk -l and parted print; do not convert a real disk just to resolve a warning. Actual local read-only lsblk and df ran successfully. fdisk and parted are missing locally, so those checks are pending.

## Verification

1/1 scoped local execution checks passed; Bash syntax passed. Original course VM execution not verified.
