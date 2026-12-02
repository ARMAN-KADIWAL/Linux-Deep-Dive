# Lab 87 — Troubleshooting Nagios and NRPE

Source: Lab 87.pdf; all pages reviewed from the private course folder. Independent source-based implementation; adaptations and validation scope are recorded below.

## Files

- [check_nagios_nrpe.sh](check_nagios_nrpe.sh)

## Run and verify

Run `bash check_nagios_nrpe.sh LOG_PATH nrpe nagios` on a VM hosting both services; choose nagios-nrpe-server or nagios4 as applicable. It distinguishes grep no-match from a failed log read and reports historical recent warning states for review, not definitive current service health. Use service journals, installed Nagios -v validation, appropriate check_nrpe commands and a scoped firewall review for diagnosis. Do not start a second NRPE daemon on an occupied port or expose 5666 publicly. Four fixture tests passed with mocked systemctl: clean log, warning log, unreadable log and inactive unit. No live troubleshooting or alert delivery verified.

## Validation

4/4 scoped local cases passed; applicable Bash/Python syntax checked. Original course VM execution not verified.
