# Linux Deep Dive 64 — AI-Driven Threat Detection and Security Automation

**Source inventory:** Lab 64.pdf (private course reference; original PDF not redistributed).

**Goal:** Flag an anomalous synthetic login count.

## Practical workflow

Run from the repository root with Python 3.10+:

```bash
python3 tools/metrics_lab.py 64
```

Run the Python example; compare false positives/negatives on labeled authorized logs and route findings for review. No actual automatic patching or threat response is enabled.

## Verification and safety

An independently authored synthetic-data Python example executed successfully. It is not a live AI deployment, trained production model, or validated original full exercise.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
