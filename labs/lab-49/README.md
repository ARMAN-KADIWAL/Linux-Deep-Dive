# Linux Deep Dive 49 — Time Synchronization with Chrony

**Source inventory:** Lab 49.pdf (private course reference; original PDF not redistributed).

**Goal:** Inspect synchronization and NTP sources.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

In a disposable VM install chrony using its package manager; systemctl status chrony or chronyd; chronyc tracking and sources -v; record offset/reachability. Do not step the time on production systems.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
