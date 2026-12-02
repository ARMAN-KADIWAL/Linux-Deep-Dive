# Lab 46 — Managing Unmounted File Systems

Source: Lab 46.pdf; all pages reviewed from the private course folder. Independent source-based implementation with documented safety adaptations.

## Files

- [mount_unmounted.sh](mount_unmounted.sh)

## Run and verify

Run `bash mount_unmounted.sh` to list candidate unmounted ext4/XFS partitions; optionally supply an explicit known test partition to print a read-only mounting plan. The script never automatically mounts all devices. Confirm device identity and that it is not used elsewhere before manually executing a reviewed plan on a disposable VM; create /mnt/mydisk, verify mount and unmount it after inspection. A dirty XFS filesystem may refuse a read-only norecovery mount; never force recovery on unknown storage. Real inventory and two fixture/invalid-device checks passed. No live mount performed.

## Validation

Bash syntax passed; 3/3 scoped local checks passed. Original course VM execution not verified.
