# Linux Deep Dive 30 — Configuring Networking in Linux

**Source inventory:** Lab 30.pdf (private course reference; original PDF not redistributed).

**Goal:** Compare dynamic and static addresses safely.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

Use an isolated VM with console access. Inspect ip -brief addr and ip route; review DHCP vs static configuration; modify only a dedicated test adapter via the installed manager; verify assigned IP and ping the private peer; restore snapshot. Never modify the active remote interface.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
