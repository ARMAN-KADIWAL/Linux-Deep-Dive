# Linux Deep Dive 55 — Configuring a DHCP Server

**Source inventory:** Lab 55.pdf (private course reference; original PDF not redistributed).

**Goal:** Create a private DHCP pool and verify leases.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

Use a fully isolated host-only network with no route to other DHCP clients. Configure a supported DHCP server (e.g. Kea) for a dedicated adapter/subnet, validate config, start and check logs; attach a test client and verify lease; stop service before reconnecting networks.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
