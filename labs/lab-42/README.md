# Linux Deep Dive 42 — Creating File Systems

**Source inventory:** Lab 42.pdf (private course reference; original PDF not redistributed).

**Goal:** Create and inspect an ext4 filesystem in a scratch image.

## Practical workflow

```bash
bash -n practice.sh
# On an appropriate isolated Linux VM:
bash practice.sh
```

Run the script on a VM with e2fsprogs and util-linux; it formats only a temporary regular file. For XFS use a separate sufficiently large scratch image with xfsprogs. Mount only a controlled loop image on a test VM. Tools were missing locally.

## Verification and safety

Syntax checked locally; runtime unavailable (ICMP capability or ext4 utilities). Do not mark complete.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
