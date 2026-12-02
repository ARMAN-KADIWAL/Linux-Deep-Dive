# Foundations 06 — Working with Ownership

**Source inventory:** Lab Name 6.pdf (private course reference; original PDF not redistributed).

**Goal:** Inspect and modify file owner and group.

## Practical workflow

```bash
bash practice.sh
```

The script checks the existing UID/GID. In a disposable VM create a test user/group, chown only a scratch file, chgrp it, verify stat, then remove the test account/group. Different-owner transfer is not tested.

## Verification and safety

The included independent, scoped Bash exercise passed syntax and runtime checks in an isolated Debian 13 Linux environment. This does not certify all original lab tasks, interactive exercises, or external integrations.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
