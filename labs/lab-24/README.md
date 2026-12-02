# Linux Deep Dive 24 — Checking and Changing Run Levels

**Source inventory:** Lab 24.pdf (private course reference; original PDF not redistributed).

**Goal:** Map legacy runlevels to systemd targets.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

In a console-access disposable VM: systemctl get-default; systemctl list-units --type=target; inspect multi-user.target and graphical.target; optionally isolate a target after snapshot and restore the prior target. Never automate a target change on a remote machine.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
