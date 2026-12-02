# Linux Deep Dive 34 — Setting Up Gateway Address

**Source inventory:** Lab 34.pdf (private course reference; original PDF not redistributed).

**Goal:** Understand and verify a default route.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

In a disposable network namespace or secondary isolated VM NIC inspect ip route; add a default route via the real lab gateway only on the isolated network; test route lookup and private connectivity; delete the test route. Never replace the host's default gateway.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
