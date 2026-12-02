# Linux Deep Dive 35 — Checking Basic Connectivity

**Source inventory:** Lab 35.pdf (private course reference; original PDF not redistributed).

**Goal:** Test loopback reachability and route lookup.

## Practical workflow

```bash
bash -n practice.sh
# On an appropriate isolated Linux VM:
bash practice.sh
```

Script requires permitted ICMP sockets. Run in a Linux VM with ping and iproute2; optionally traceroute only an authorized private peer. Sandbox ICMP was blocked.

## Verification and safety

Syntax checked locally; runtime unavailable (ICMP capability or ext4 utilities). Do not mark complete.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
