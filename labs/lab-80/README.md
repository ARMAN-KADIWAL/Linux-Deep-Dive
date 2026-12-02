# Linux Deep Dive 80 — Setting Up Load Balancer Network

**Source inventory:** Lab 80.pdf (private course reference; original PDF not redistributed).

**Goal:** Deploy and validate private health-checked load balancing.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

Use one private HAProxy/Nginx VM and two test backends. Set timeouts and health checks, validate config, verify both backends receive traffic, stop one controlled backend, verify failover, restore it; avoid exposing admin endpoints.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
