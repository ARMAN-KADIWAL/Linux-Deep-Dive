# Linux Deep Dive 02 — Understanding Linux File Systems

**Source inventory:** Lab 2.pdf (private course reference; original PDF not redistributed).

**Goal:** Inspect mounted filesystems and block devices.

## Practical workflow

```bash
bash practice.sh
```

df -h; findmnt -T .; lsblk -f; compare ext4, XFS and Btrfs features separately; no real disks are changed.

## Verification and safety

The included independent, scoped Bash exercise passed syntax and runtime checks in an isolated Debian 13 Linux environment. This does not certify all original lab tasks, interactive exercises, or external integrations.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
