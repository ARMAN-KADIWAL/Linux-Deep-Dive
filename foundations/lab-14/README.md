# Foundations 14 — Basic Process Management

**Source inventory:** Lab Name 14.pdf (private course reference; original PDF not redistributed).

**Goal:** Find a child process and send a targeted termination signal.

## Practical workflow

```bash
bash practice.sh
```

Start sleep in background; inspect ps -p for its PID; terminate only that child; confirm exit. Avoid broad killall on a shared system.

## Verification and safety

The included independent, scoped Bash exercise passed syntax and runtime checks in an isolated Debian 13 Linux environment. This does not certify all original lab tasks, interactive exercises, or external integrations.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
