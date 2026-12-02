# Lab 60 — Introduction to rkhunter

Source: Lab 60.pdf; all pages reviewed from the private course folder. Independent source-based implementation with documented corrections and safety adaptations.

## Files

- [rkhunter_scan.sh](rkhunter_scan.sh)

## Run and verify

Install rkhunter on a disposable VM. Only initialize or refresh the file-properties baseline after independently establishing a trusted system state; never blindly accept modifications. Review the installed version's supported config directives before enabling warnings or mail. Use `bash rkhunter_scan.sh NEW_LOG [AUTHORIZED_EMAIL]`; the wrapper captures warnings and preserves nonzero scan status, requires a fresh log and sends minimal optional alerts. A clean result does not prove absence of a rootkit. In the VM perform the source's manual check/update steps using the installed version's documentation and examine warnings and the native log. Schedule the wrapper with unique log paths if required. Four mock scan/mail cases passed; real rkhunter scans, baseline update, cron and delivery pending.

## Validation

4/4 scoped local checks passed; script syntax checked. Original course VM execution not verified.
