# Linux Deep Dive 46 — Managing Unmounted File Systems

**Source inventory:** Lab 46.pdf (private course reference; original PDF not redistributed).

**Goal:** Inspect unmounted devices and mount only known scratch storage.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

lsblk -f; findmnt; identify a controlled loop image; use a dedicated mount directory and check findmnt; unmount and clean up. Never automatically mount all detected disks.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
