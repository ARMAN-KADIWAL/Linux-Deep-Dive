# Lab 73 — Installing and Configuring Squid Proxy Server

Source: Lab 73.pdf; all pages reviewed from the private course folder. Independent source-based implementation; adaptations and validation scope are recorded below.

## Files

- [manage_squid.sh](manage_squid.sh)
- [squid.conf](squid.conf)

## Run and verify

Install Squid in an isolated VM, review systemctl status and journal logs. The candidate squid.conf binds to loopback and retains the 100 MB cache example. Review supported directives and initialize dedicated cache storage with appropriate ownership before running squid -k parse and starting the service. `bash manage_squid.sh add lab_office 192.168.1.0/24` generates candidate entries; `remove lab_office` prints exact removal guidance. Insert reviewed ACLs before the final deny rule, not after it; keep destination port restrictions and review bind address, firewall and permitted private destinations before remote testing. Never expose an unrestricted forward proxy. Test allowed and denied clients only in your private topology and restore the config afterward. Four candidate and input checks passed; actual Squid parsing, service and proxy traffic pending.

## Validation

4/4 scoped local checks passed. Applicable script syntax checked. Original course VM execution not verified.
