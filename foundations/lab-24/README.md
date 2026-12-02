# Foundations 24 — Disk Usage and File Size

**Source inventory:** Lab Name 24.pdf (private course reference; original PDF not redistributed).

**Goal:** Compare logical file size, allocated space and filesystem capacity.

## Practical workflow

```bash
bash practice.sh
```

stat -c %s; du -ah; df -h; observe how sparse files differ from allocated size.

## Verification and safety

The included independent, scoped Bash exercise passed syntax and runtime checks in an isolated Debian 13 Linux environment. This does not certify all original lab tasks, interactive exercises, or external integrations.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
