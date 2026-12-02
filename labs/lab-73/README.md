# Linux Deep Dive 73 — Installing and Configuring Squid Proxy Server

**Source inventory:** Lab 73.pdf (private course reference; original PDF not redistributed).

**Goal:** Configure a restricted test proxy.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

Private VM: install squid, define ACL for the explicit lab client, deny other clients, validate squid -k parse; restart and curl through proxy to an authorized test endpoint; verify allowed/denied access. Never create an open proxy.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
