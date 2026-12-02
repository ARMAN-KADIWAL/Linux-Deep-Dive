# Lab 45 — Configuring Permanent Mount Points

Source: Lab 45.pdf; all pages reviewed from the private course folder. Independent source-based implementation with documented safety adaptations.

## Files

- [add_mount.sh](add_mount.sh)

## Run and verify

Run `bash add_mount.sh DEVICE /mnt/data ext4` (or xfs) with a known lab filesystem. The script prints a candidate entry with matching UUID/type, nofail and a filesystem-appropriate check pass. It deliberately does not edit /etc/fstab or mount everything. In a snapshot-backed VM back up fstab, create the intended test directory, review duplicates and the candidate, validate the complete file with findmnt --verify --tab-file before installing, reload systemd if applicable and mount only the lab target. Reboot from console and verify persistence; remove the test entry afterward. Five mocked blkid/input checks passed. Actual persistent mount and reboot pending.

## Validation

Bash syntax passed; 5/5 scoped local checks passed. Original course VM execution not verified.
