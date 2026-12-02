# Linux Deep Dive 47 — Configuring Logical Volume Manager (LVM)

**Source inventory:** Lab 47.pdf (private course reference; original PDF not redistributed).

**Goal:** Practice PV, VG and LV lifecycle on disposable storage.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

On a snapshot-backed VM attach a new empty test disk or use a dedicated loop image; confirm its identity and no existing signatures; use pvcreate, vgcreate with a unique lab VG, lvcreate, then pvs/vgs/lvs. Format only the new LV and remove it after unmounting, followed by lab VG/PV cleanup. Do not reuse real devices.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
