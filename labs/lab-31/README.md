# Linux Deep Dive 31 — Networking with DHCP

**Source inventory:** Lab 31.pdf (private course reference; original PDF not redistributed).

**Goal:** Inspect leases and renew only a dedicated test adapter.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

Use isolated DHCP server/client VMs. Check ip addr, network manager status and DHCP logs; renew the lab-only adapter using its configured manager, verify lease/address/route. Do not run DHCP renewal on the management adapter.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
