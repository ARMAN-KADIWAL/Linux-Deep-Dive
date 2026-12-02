# Linux Deep Dive 33 — Configuring DNS Server Address

**Source inventory:** Lab 33.pdf (private course reference; original PDF not redistributed).

**Goal:** Inspect resolver behavior and test name resolution.

## Practical workflow

```bash
bash practice.sh
```

Script checks localhost and resolver listing. In a VM use resolvectl status if systemd-resolved is active; configure DNS through the actual network manager, test dig/nslookup on the authorized network, revert. Do not blindly overwrite managed /etc/resolv.conf.

## Verification and safety

The included independent, scoped Bash exercise passed syntax and runtime checks in an isolated Debian 13 Linux environment. This does not certify all original lab tasks, interactive exercises, or external integrations.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
