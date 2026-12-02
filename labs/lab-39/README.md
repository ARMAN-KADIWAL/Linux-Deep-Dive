# Linux Deep Dive 39 — Understanding Partitions

**Source inventory:** Lab 39.pdf (private course reference; original PDF not redistributed).

**Goal:** Identify block devices and their partition layout.

## Practical workflow

```bash
bash practice.sh
```

Run lsblk and inspect /proc/partitions; in a full VM use fdisk -l or parted -l read-only. Explain partition table and filesystem distinction.

## Verification and safety

The included independent, scoped Bash exercise passed syntax and runtime checks in an isolated Debian 13 Linux environment. This does not certify all original lab tasks, interactive exercises, or external integrations.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
