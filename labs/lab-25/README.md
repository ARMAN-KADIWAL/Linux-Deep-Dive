# Linux Deep Dive 25 — Copying Files Between Systems

**Source inventory:** Lab 25.pdf (private course reference; original PDF not redistributed).

**Goal:** Validate file synchronization and secure transfer concepts.

## Practical workflow

```bash
bash practice.sh
```

Script tests rsync locally with checksums. In two authorized VMs use ssh-keygen, verify the SSH host key, install the public key, scp a fixture or rsync -av -e ssh, then compare sha256sum at both ends. Remote authentication/transfer is unverified.

## Verification and safety

The included independent, scoped Bash exercise passed syntax and runtime checks in an isolated Debian 13 Linux environment. This does not certify all original lab tasks, interactive exercises, or external integrations.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
