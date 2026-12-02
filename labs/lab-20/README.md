# Linux Deep Dive 20 — Compiling Software from Source Code

**Source inventory:** Lab 20.pdf (private course reference; original PDF not redistributed).

**Goal:** Compile a tiny C program and verify its output.

## Practical workflow

```bash
bash practice.sh
```

The script builds an original local C fixture with make. For upstream projects verify source checksum/signature, inspect ./configure options, build as an unprivileged user and install to a scratch prefix rather than system paths.

## Verification and safety

The included independent, scoped Bash exercise passed syntax and runtime checks in an isolated Debian 13 Linux environment. This does not certify all original lab tasks, interactive exercises, or external integrations.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
