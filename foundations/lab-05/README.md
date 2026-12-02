# Foundations 05 — File Permissions Basics

**Source inventory:** Lab Name 5.pdf (private course reference; original PDF not redistributed).

**Goal:** Use symbolic and numeric permissions to enforce intended access.

## Practical workflow

```bash
bash practice.sh
```

stat -c %a note; chmod 640 note; chmod u+x note; inspect ls -l.

## Verification and safety

The included independent, scoped Bash exercise passed syntax and runtime checks in an isolated Debian 13 Linux environment. This does not certify all original lab tasks, interactive exercises, or external integrations.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
