# Linux Deep Dive 48 — Overview of Linux Services

**Source inventory:** Lab 48.pdf (private course reference; original PDF not redistributed).

**Goal:** Inspect service states and understand enable/start distinctions.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

Use a systemd VM: systemctl list-units --type=service; systemctl list-unit-files; systemctl status on a dedicated lab service; create a harmless oneshot service, systemd-analyze verify its unit, start it and inspect journalctl -u, then remove it.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
