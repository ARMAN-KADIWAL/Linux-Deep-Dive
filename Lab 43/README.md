# Lab 43 — Identifying File System Types

Source: Lab 43.pdf; all pages reviewed from the private course folder. Independent source-based implementation with documented safety adaptations.

## Files

- [fs_identifier.sh](fs_identifier.sh)

## Run and verify

Run `bash fs_identifier.sh`. Compare lsblk -f and authorized `blkid` output; the summary selects explicit NAME and FSTYPE columns, not the ambiguous second column of default lsblk -f output. For ext4 inspect tune2fs -l on the dedicated test filesystem; use xfs_info for the supported XFS device/mount. Both journal metadata, but limits and performance depend on configuration and workload. Optional bonnie++ benchmarking should use a dedicated test directory with reviewed capacity limits. Real read-only inventory and a mocked ext4/XFS fixture passed; feature inspection and benchmark not executed.

## Validation

Bash syntax passed; 2/2 scoped local checks passed. Original course VM execution not verified.
