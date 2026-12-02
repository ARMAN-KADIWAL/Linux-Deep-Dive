# Linux Deep Dive 51 — Passwordless SSH Authentication

**Source inventory:** Lab 51.pdf (private course reference; original PDF not redistributed).

**Goal:** Use a dedicated key pair and verify key-only login.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

Generate a passphrase-protected test key with ssh-keygen -t ed25519 -f a scratch path; copy only its public key to an authorized lab VM, verify host key, test ssh -i scratch-key -o BatchMode=yes; remove the test authorized key and private key locally. Never commit keys.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
