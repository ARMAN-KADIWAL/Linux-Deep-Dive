# Linux Deep Dive 22 — System Performance Reporting

**Source inventory:** Lab 22.pdf (private course reference; original PDF not redistributed).

**Goal:** Collect load and available memory in CSV format.

## Practical workflow

```bash
bash practice.sh
```

The script samples /proc and vmstat. In a full VM use top/htop/sar if available, record time series and schedule a reviewed cron job to write a report; scheduled collection is not tested.

## Verification and safety

The included independent, scoped Bash exercise passed syntax and runtime checks in an isolated Debian 13 Linux environment. This does not certify all original lab tasks, interactive exercises, or external integrations.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
