# Foundations 21 — Package Management: APT

**Source inventory:** Lab Name 21.pdf (private course reference; original PDF not redistributed).

**Goal:** Inspect package metadata and simulate a package operation.

## Practical workflow

```bash
bash practice.sh
```

apt-cache show bash; apt-get -s install bash; in a disposable Debian/Ubuntu VM use sudo apt update, install a harmless package and remove only that package; live installation/removal is not tested.

## Verification and safety

The included independent, scoped Bash exercise passed syntax and runtime checks in an isolated Debian 13 Linux environment. This does not certify all original lab tasks, interactive exercises, or external integrations.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
