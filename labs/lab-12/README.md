# Linux Deep Dive 12 — Managing Package Dependencies with YUM

**Source inventory:** Lab 12.pdf (private course reference; original PDF not redistributed).

**Goal:** Inspect dependencies and understand transaction resolution.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

dnf repoquery --requires tree; sudo dnf install --assumeno tree; review the dependency plan; install only after review, then rpm -q tree; remove only the added package.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
