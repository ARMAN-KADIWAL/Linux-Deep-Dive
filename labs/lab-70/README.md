# Linux Deep Dive 70 — Configuring Virtual Hosts on Apache

**Source inventory:** Lab 70.pdf (private course reference; original PDF not redistributed).

**Goal:** Serve two separate sites using host headers.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

On a private VM create two distinct roots and configs with ServerName lab-a.test and lab-b.test, test apachectl configtest, reload, use curl -H 'Host: lab-a.test' and the second host against the private listener; verify different content and remove configs.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
