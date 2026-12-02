# Linux Deep Dive 68 — Configuring Apache with SSL

**Source inventory:** Lab 68.pdf (private course reference; original PDF not redistributed).

**Goal:** Generate and verify a local self-signed certificate.

## Practical workflow

```bash
bash practice.sh
```

Script validates certificate expiration, subject and trust using OpenSSL. In a disposable Apache VM configure a private HTTPS virtual host, use apachectl configtest and curl --cacert cert.pem to verify hostname/TLS; no actual Apache TLS endpoint tested.

## Verification and safety

The included independent, scoped Bash exercise passed syntax and runtime checks in an isolated Debian 13 Linux environment. This does not certify all original lab tasks, interactive exercises, or external integrations.

Use only disposable or explicitly authorized lab systems. Do not publish credentials, IP inventories, course handouts, private keys or personal screenshots. Record actual exit codes and redacted observations after executing any untested steps.
