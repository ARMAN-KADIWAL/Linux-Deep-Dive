# Lab 41 — Creating Partitions

Source: Lab 41.pdf; all pages reviewed from the private course folder. Independent source-based implementation with documented safety adaptations.

## Files

- [create_partition.sh](create_partition.sh)

## Run and verify

Run `bash create_partition.sh` to review the plan. On a disposable VM with fdisk, run `bash create_partition.sh --apply`. The original 5 GiB MBR partition is created on a fresh 6 GiB sparse image rather than /dev/sdb. Inspect with fdisk -l on the printed image. For the original lsblk/blkid exercise attach only this image using a fresh loop device with partition scanning, inspect the resulting partition, and detach it when done. The image is retained for inspection; remove only this image after detaching. Plan, invalid mode and missing-fdisk refusal checked; actual partition creation untested.

## Validation

Bash syntax passed; 3/3 scoped local checks passed. Original course VM execution not verified.
