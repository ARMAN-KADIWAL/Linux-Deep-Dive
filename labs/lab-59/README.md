# Linux Deep Dive 59 — Introduction to Open Source Antivirus

**Source inventory:** Lab 59.pdf (private course reference; original PDF not redistributed).

**Goal:** Scan a harmless controlled directory using ClamAV.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

Install ClamAV in a disposable VM; update definitions with the supported updater; clamscan -r on a scratch directory; inspect exit code and report. Use a vendor-supported harmless EICAR test only if authorized; never automatically delete detected files.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
