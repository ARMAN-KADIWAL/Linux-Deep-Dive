# Linux Deep Dive 11 — Introduction to YUM Package Manager

**Source inventory:** Lab 11.pdf (private course reference; original PDF not redistributed).

**Goal:** Manage packages on a supported RPM distribution.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

In a disposable RPM VM: dnf repolist; dnf search tree; sudo dnf install tree; rpm -q tree; sudo dnf remove tree; inspect dnf check-update (exit 100 means updates available). Record transaction history.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
