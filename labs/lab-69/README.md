# Linux Deep Dive 69 — SSL Certificates in a Real-world Scenario

**Source inventory:** Lab 69.pdf (private course reference; original PDF not redistributed).

**Goal:** Plan a trusted certificate issuance and renewal workflow.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

Requires an authorized domain and reachable validation method. Use a test environment and certificate staging first, verify DNS ownership, obtain certificate via supported ACME client, validate Apache config and HTTPS, test renewal dry-run. Never share private keys or request certificates for domains you do not control.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
