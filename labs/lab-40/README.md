# Linux Deep Dive 40 — Managing Partitions

**Source inventory:** Lab 40.pdf (private course reference; original PDF not redistributed).

**Goal:** Practice partition changes without touching host disks.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

Create a disposable regular-file disk image with truncate -s 128M disk.img. In a snapshot-backed VM use parted disk.img mklabel gpt and create/list/delete only image partitions; verify with parted disk.img print. Never target an existing device.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
