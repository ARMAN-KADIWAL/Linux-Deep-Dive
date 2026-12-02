# Linux Deep Dive 77 — Introduction to Failover

**Source inventory:** Lab 77.pdf (private course reference; original PDF not redistributed).

**Goal:** Observe a controlled primary-link failure.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

On a lab-only active-backup bond with two test NICs, monitor private ping and active slave, disconnect the primary lab link via hypervisor or manager, observe recovery through secondary, reconnect and verify. Never disconnect management NIC.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
