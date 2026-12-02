# Linux Deep Dive 79 — Introduction to Load Balancing

**Source inventory:** Lab 79.pdf (private course reference; original PDF not redistributed).

**Goal:** Compare distribution strategies on private backend services.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

On isolated VMs run two simple HTTP servers returning different IDs, configure HAProxy with roundrobin, haproxy -c -f config, send repeated curl requests through lab listener, compare counts; stop one test backend and verify recovery.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
