# Linux Deep Dive 43 — Identifying File System Types

**Source inventory:** Lab 43.pdf (private course reference; original PDF not redistributed).

**Goal:** Identify a known filesystem using blkid.

## Practical workflow

```bash
bash -n practice.sh
# On an appropriate isolated Linux VM:
bash practice.sh
```

Run the ext4 image script in a VM with e2fsprogs; compare blkid and lsblk -f for controlled ext4/XFS examples. Sandbox could not run mkfs.ext4.

## Verification and safety

Syntax checked locally; runtime unavailable (ICMP capability or ext4 utilities). Do not mark complete.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
