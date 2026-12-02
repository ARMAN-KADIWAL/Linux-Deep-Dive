# Linux Deep Dive 52 — Configuring NFS File Services

**Source inventory:** Lab 52.pdf (private course reference; original PDF not redistributed).

**Goal:** Export a restricted scratch directory and mount it from a private client.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

Two isolated VMs: install nfs-kernel-server/nfs-common or distribution equivalents; export a dedicated directory to the single client IP with root_squash; run exportfs -rav; mount from client, verify allowed read/write, unmount and remove only lab export.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
