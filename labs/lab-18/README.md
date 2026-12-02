# Linux Deep Dive 18 — Querying and Verifying a Package

**Source inventory:** Lab 18.pdf (private course reference; original PDF not redistributed).

**Goal:** Verify package presence, metadata and changed files.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

rpm -q bash; rpm -qi bash; rpm -V bash; inspect any reported digest or metadata differences rather than assuming compromise.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
