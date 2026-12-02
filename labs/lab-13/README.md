# Linux Deep Dive 13 — Setting Up Repositories for YUM

**Source inventory:** Lab 13.pdf (private course reference; original PDF not redistributed).

**Goal:** Create and inspect a repository configuration without trusting unknown packages.

## Practical workflow

Use the environment-specific workflow below. Confirm prerequisites and a rollback plan before any system changes.

In a disposable VM, build a local repository from authorized signed RPMs using createrepo_c; create a repo file under a scratch reposdir using a file:// baseurl and gpgcheck=1 with a trusted key; dnf --setopt=reposdir=/path/to/scratch repolist; verify metadata and remove the scratch config.

## Verification and safety

An original objective-based practice runbook is available. No runtime or course-completion evidence exists for this exercise yet.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
