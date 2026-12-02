# Lab 66 — Understanding Web Servers

Source: Lab 66.pdf; all pages reviewed from the private course folder. Independent source-based implementation; adaptations and test boundaries are documented below.

## Files

- [apache_manager.sh](apache_manager.sh)

## Run and verify

Install apache2 on a disposable Debian/Ubuntu VM and review systemctl status and a localhost HTTP request. On RHEL adapt the service name to httpd. `bash apache_manager.sh status` queries status; start/stop/restart default to plans, with explicit --apply and console confirmation for the dedicated VM. No global host service was changed. Four local cases passed (mocked status, plan, invalid action and noninteractive refusal). Real Apache serving separately tested under Labs 67–70.

## Validation

4/4 scoped local checks passed. Script syntax checked. Original course VM execution not verified.
