# Lab 42 — Creating File Systems

Source: Lab 42.pdf; all pages reviewed from the private course folder. Independent source-based implementation with documented safety adaptations.

## Files

- [create_fs.sh](create_fs.sh)

## Run and verify

Use `bash create_fs.sh ext4` or `bash create_fs.sh xfs` to review the plan. On an authorized disposable VM install e2fsprogs/xfsprogs as applicable and use `sudo bash create_fs.sh ext4 --apply` or the XFS variant. Each run creates a new 512 MiB regular-file image rather than reformatting an existing partition. It attempts a temporary loop mount, writes and verifies a sample file, and unmounts via an EXIT trap; the scratch image remains. If formatting fails on a regular file consult the installed mkfs documentation. Compare lsblk and df -hT. Do not format a mounted or existing production device. Both plans, unsupported type and missing-tool refusal tested. Actual ext4/XFS formatting and mounts pending.

## Validation

Bash syntax passed; 4/4 scoped local checks passed. Original course VM execution not verified.
