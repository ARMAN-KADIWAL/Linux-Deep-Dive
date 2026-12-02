# Lab 2 — Understanding Linux File Systems

Source: Lab 2.pdf, reviewed in full from the private course folder. Independent source-based implementation; fixes and limitations are recorded below.

## Files

- [fs_monitor.sh](fs_monitor.sh)

## Run and validation

Run `bash fs_monitor.sh`. Compare `lsblk -f`, `df -hT` and `mount`; interpret filesystem type, usage and inode counts. Locally the monitor ran successfully. The awk filter handles an empty match without failing; no filesystem changes.

Run in the lab directory or a temporary copy. Generated outputs and secrets should not be committed.
