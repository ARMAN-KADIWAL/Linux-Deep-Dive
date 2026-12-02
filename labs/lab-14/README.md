# Linux Deep Dive 14 — Installing, Removing, and Updating Packages with YUM

**Source inventory:** Lab 14.pdf (private course reference; original PDF not redistributed).

**Goal:** Review package transactions and periodic maintenance.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

dnf list installed; dnf check-update; use sudo dnf install tree and sudo dnf remove tree only on a test VM; use dnf upgrade --assumeno to review updates. Schedule a read-only check rather than unattended upgrades; inspect dnf history.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
