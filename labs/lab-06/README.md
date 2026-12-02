# Linux Deep Dive 06 — Permissions and User Management

**Source inventory:** Lab 6.pdf (private course reference; original PDF not redistributed).

**Goal:** Apply ownership and permissions with a least-privilege mindset.

## Practical workflow

```bash
bash practice.sh
```

Local script checks chmod and current UID/GID. On a disposable VM create a dedicated test account and group with useradd/groupadd, use usermod to assign membership, chown a scratch file, verify id/stat, then remove only created accounts. Account management is not tested.

## Verification and safety

The included independent, scoped Bash exercise passed syntax and runtime checks in an isolated Debian 13 Linux environment. This does not certify all original lab tasks, interactive exercises, or external integrations.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
