# Linux Deep Dive 84 — Installing NRPE Agent

**Source inventory:** Lab 84.pdf (private course reference; original PDF not redistributed).

**Goal:** Connect a monitoring server to a restricted private agent.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

Two authorized VMs: install NRPE and check plugins, restrict allowed_hosts to monitoring IP, avoid arbitrary command arguments, check service and private port, run check_nrpe against lab client with TLS as supported; review logs.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
