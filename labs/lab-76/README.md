# Linux Deep Dive 76 — Setting Up Teaming Network

**Source inventory:** Lab 76.pdf (private course reference; original PDF not redistributed).

**Goal:** Configure a test network team where supported.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

Use an isolated VM with NetworkManager/teamd support and spare NICs; check version and support first, create a lab team and ports, inspect teamdctl state, verify connectivity and remove config. On newer systems prefer bonding when teaming is unavailable.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
