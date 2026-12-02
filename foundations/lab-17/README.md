# Foundations 17 — Network Tools Overview

**Source inventory:** Lab Name 17.pdf (private course reference; original PDF not redistributed).

**Goal:** Inspect loopback and resolver output.

## Practical workflow

```bash
bash practice.sh
```

ip addr show; ip route; getent hosts localhost. In your authorized VM also use ping -c 2 127.0.0.1 and dig localhost or nslookup localhost. External DNS and ICMP are not validated.

## Verification and safety

The included independent, scoped Bash exercise passed syntax and runtime checks in an isolated Debian 13 Linux environment. This does not certify all original lab tasks, interactive exercises, or external integrations.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
