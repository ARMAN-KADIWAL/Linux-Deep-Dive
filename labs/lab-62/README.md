# Linux Deep Dive 62 — Securing the SSH Protocol

**Source inventory:** Lab 62.pdf (private course reference; original PDF not redistributed).

**Goal:** Harden SSH after verified key access.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

Use a snapshot-backed VM console and test client. Check sshd -T and sshd -t; configure key authentication and disable password authentication only after a second verified login works; reload and test allowed/denied authentication; retain rollback access.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
