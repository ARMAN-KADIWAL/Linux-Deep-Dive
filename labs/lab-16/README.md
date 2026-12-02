# Linux Deep Dive 16 — Using RPM Commands for Package Management

**Source inventory:** Lab 16.pdf (private course reference; original PDF not redistributed).

**Goal:** Query and verify RPM packages.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

rpm -qa; rpm -qi bash; rpm -ql bash; rpm -V bash. For an authorized downloaded signed RPM use rpm -K and rpm -qip; prefer dnf install ./package.rpm to resolve dependencies.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
