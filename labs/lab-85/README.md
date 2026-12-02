# Linux Deep Dive 85 — NRPE Process and Port Understanding

**Source inventory:** Lab 85.pdf (private course reference; original PDF not redistributed).

**Goal:** Inspect the NRPE process and restricted listener.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

On a configured lab VM use systemctl status nagios-nrpe-server (or nrpe), ss -lnt and journalctl -u; from authorized monitoring host use check_nrpe; verify expected port 5666 and restrict access.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
