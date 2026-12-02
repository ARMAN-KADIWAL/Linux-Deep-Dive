# Lab 65 — Final Project - Linux Security Automation

Source: Lab 65.pdf; all pages reviewed from the private course folder. Independent source-based implementation; adaptations and test boundaries are documented below.

## Files

- [clamscan_daily.sh](clamscan_daily.sh)
- [jail.local](jail.local)
- [my.rules](my.rules)
- [rkhunter_scan.sh](rkhunter_scan.sh)
- [security_automation.sh](security_automation.sh)

## Run and verify

Run `bash security_automation.sh` for inventory. Use `bash clamscan_daily.sh LAB_DIRECTORY NEW_LOG` and `bash rkhunter_scan.sh NEW_LOG` with installed tools on an authorized VM; review return codes, do not delete detected files or refresh trusted baselines automatically. The source audit and Fail2Ban directives are included as candidates; check whether auth.log exists and configure appropriate log backend, test audit rules and fail2ban configuration before enabling. Review Lab 62 SSH hardening and Lab 57 firewall plans with console recovery and verified management access. Schedule scans with unique log paths only after manual validation. Six local checks passed including real inventory, mock scanner results and candidate text checks. No live auditd, Fail2Ban, firewall, antivirus or SSH deployment verified.

## Validation

6/6 scoped local checks passed. Script syntax checked. Original course VM execution not verified.
