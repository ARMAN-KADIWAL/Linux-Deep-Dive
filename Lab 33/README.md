# Lab 33 — Configuring DNS Server Address

Source: Lab 33.pdf; all pages reviewed from the private course folder. Independent source-based code with documented adaptations.

## Files

- [dns_checker.sh](dns_checker.sh)
- [resolv.conf](resolv.conf)

## Run and verify

Run `bash dns_checker.sh` on a VM with dig; it reads nameserver entries and verifies an actual A-record answer rather than relying on dig exit status alone. The optional first argument changes the inspected file only, not the system resolver dig queries. `resolv.conf` is a sample; do not overwrite a managed or symlinked system resolver file. Check the current manager and configure DNS there. Use `dig example.com` and `nslookup example.com` for the manual tasks. Four local cases used mocked dig and fixture files, including empty answer, query failure and missing nameserver. Real DNS traffic not tested.

## Verification

4/4 scoped local execution checks passed; Bash syntax passed. Original course VM execution not verified.
