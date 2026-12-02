# Foundations 09 — Working with Links

**Source inventory:** Lab Name 9.pdf (private course reference; original PDF not redistributed).

**Goal:** Compare hard-link inodes and symbolic links, including dangling links.

## Practical workflow

```bash
bash practice.sh
```

ln original hard; ln -s original soft; stat -c %i; unlink original and compare behavior.

## Verification and safety

The included independent, scoped Bash exercise passed syntax and runtime checks in an isolated Debian 13 Linux environment. This does not certify all original lab tasks, interactive exercises, or external integrations.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
