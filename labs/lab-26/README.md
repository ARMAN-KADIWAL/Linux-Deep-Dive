# Linux Deep Dive 26 — Managing User Permissions with Sudoers

**Source inventory:** Lab 26.pdf (private course reference; original PDF not redistributed).

**Goal:** Design and validate a narrow sudo policy.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

On a disposable VM create a test group and a root-owned scratch command; create a drop-in with visudo -f /etc/sudoers.d/linux-lab, restrict exact executable and arguments, run visudo -c, test sudo -l -U testuser, remove the drop-in and recheck. Avoid NOPASSWD:ALL.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
