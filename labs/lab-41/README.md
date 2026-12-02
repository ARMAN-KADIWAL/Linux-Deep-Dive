# Linux Deep Dive 41 — Creating Partitions

**Source inventory:** Lab 41.pdf (private course reference; original PDF not redistributed).

**Goal:** Create and verify a partition table in a scratch image.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

Use truncate -s 128M disk.img in a new directory; use fdisk disk.img interactively to create a GPT partition, review p before w, then fdisk -l disk.img. Delete the scratch image after validation.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
