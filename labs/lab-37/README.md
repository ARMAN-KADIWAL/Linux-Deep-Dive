# Linux Deep Dive 37 — Setting Up 2nd IP Address (Sub Interface)

**Source inventory:** Lab 37.pdf (private course reference; original PDF not redistributed).

**Goal:** Assign an extra address to a dedicated test interface.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

In a network namespace or isolated VM adapter use ip addr add 192.0.2.20/24 dev TEST_IFACE; inspect ip addr show dev TEST_IFACE; remove the same address. Replace TEST_IFACE with the dedicated adapter, not SSH/management.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
