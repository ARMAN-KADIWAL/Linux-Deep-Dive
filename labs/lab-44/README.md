# Linux Deep Dive 44 — Mounting File Systems

**Source inventory:** Lab 44.pdf (private course reference; original PDF not redistributed).

**Goal:** Mount and unmount a controlled filesystem.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

On a disposable VM create a scratch image, format that file with mkfs.ext4, create an empty mount directory, sudo mount -o loop disk.img mountpoint; verify findmnt, write/read fixture; sudo umount mountpoint before deleting image.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
