# Linux Deep Dive 61 — Scanning and Dealing with Open Ports

**Source inventory:** Lab 61.pdf (private course reference; original PDF not redistributed).

**Goal:** Inspect listening sockets and verify a loopback TCP service.

## Practical workflow

```bash
bash practice.sh
```

Script checks local ss and an ephemeral loopback connection. In an authorized isolated lab only, compare ss -lnt with a narrowly scoped nmap check against your own test host; close an unnecessary test port after validation. No external scan or firewall change tested.

## Verification and safety

The included independent, scoped Bash exercise passed syntax and runtime checks in an isolated Debian 13 Linux environment. This does not certify all original lab tasks, interactive exercises, or external integrations.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
