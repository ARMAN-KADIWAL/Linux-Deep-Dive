# Linux Deep Dive 17 — Installing a Package with YUM and RPM

**Source inventory:** Lab 17.pdf (private course reference; original PDF not redistributed).

**Goal:** Install an authorized RPM and log the transaction result.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

In a disposable VM use dnf download (if plugin installed) to obtain a signed test package; rpm -K; sudo dnf install ./package.rpm; rpm -q package-name; record command status and dnf history. Never bypass signatures/dependency checks.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
