# Linux Deep Dive 88 — Setting Up Docker Containers Monitoring

**Source inventory:** Lab 88.pdf (private course reference; original PDF not redistributed).

**Goal:** Monitor a controlled test container without exposing the Docker socket.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

In an authorized Docker VM create a dedicated harmless container, inspect docker ps/stats, use a least-privilege monitoring wrapper with predefined container name and exit statuses, validate Nagios configuration and stop/restart test container to verify alerts. Docker socket access is privileged.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
