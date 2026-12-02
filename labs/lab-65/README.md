# Linux Deep Dive 65 — Final Project - Linux Security Automation

**Source inventory:** Lab 65.pdf (private course reference; original PDF not redistributed).

**Goal:** Combine defensive checks with change control.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

On an isolated VM build read-only inventory (ss, package checks, SSH config), verify firewall plan and ClamAV/rkhunter reports; record baseline hashes of scratch configs, compare a controlled modification, review findings and apply approved test changes only. Full integration is not tested.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
