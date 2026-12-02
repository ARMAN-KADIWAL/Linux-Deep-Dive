# Linux Deep Dive 36 — Configuring Static Route

**Source inventory:** Lab 36.pdf (private course reference; original PDF not redistributed).

**Goal:** Add and remove a route in an isolated routing table.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

In a network namespace with a test veth peer use ip route add for a private lab subnet via the test peer, ip route get to verify, ip route del to clean up. No modification of the host routing table.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
