# Linux Deep Dive 50 — Configuring SSH for Remote Access

**Source inventory:** Lab 50.pdf (private course reference; original PDF not redistributed).

**Goal:** Install, inspect and test a dedicated SSH server.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

Two isolated VMs with console access: install openssh-server; validate sudo sshd -t; check service and listen port; allow access only from the lab client network; verify host key and connect, then remove test rules. Never expose a password-enabled server publicly.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
