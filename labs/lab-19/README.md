# Linux Deep Dive 19 — Removing Packages with YUM and RPM

**Source inventory:** Lab 19.pdf (private course reference; original PDF not redistributed).

**Goal:** Review removals and orphaned dependencies.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

Choose a package installed specifically for the lab. dnf remove --assumeno tree; inspect reverse dependencies; sudo dnf remove tree if safe; rpm -q tree should report absent; review dnf autoremove --assumeno. Never remove system-critical packages.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
