# Linux Deep Dive 45 — Configuring Permanent Mount Points

**Source inventory:** Lab 45.pdf (private course reference; original PDF not redistributed).

**Goal:** Validate an fstab example without editing the host.

## Practical workflow

```bash
bash practice.sh
```

The script validates a scratch fstab using findmnt --verify --tab-file. In a snapshot-backed VM add a reviewed UUID-based entry for a dedicated test disk using nofail, validate and test mount before reboot; remove the entry after testing.

## Verification and safety

The included independent, scoped Bash exercise passed syntax and runtime checks in an isolated Debian 13 Linux environment. This does not certify all original lab tasks, interactive exercises, or external integrations.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
