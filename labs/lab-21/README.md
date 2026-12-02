# Linux Deep Dive 21 — Booting into Single-User Mode

**Source inventory:** Lab 21.pdf (private course reference; original PDF not redistributed).

**Goal:** Practice maintenance and return to normal boot.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

Use a snapshot-backed VM with console access. Check systemctl get-default; review rescue.target and emergency.target; test rescue mode from the console only; inspect journalctl -b, then restore the normal target or reboot. Record console access and rollback. Never do this over a remote production session.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
