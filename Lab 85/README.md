# Lab 85 — NRPE Process and Port Understanding

Source: Lab 85.pdf; all pages reviewed from the private course folder. Independent source-based implementation; adaptations and validation scope are recorded below.

## Files

- [check_nrpe_service.sh](check_nrpe_service.sh)

## Run and verify

Run `bash check_nrpe_service.sh` on a configured NRPE VM. It checks the process then local TCP connectivity using nc exit status, not English output text. Optional port argument is useful for isolated testing. A listening port does not establish NRPE protocol health: run the installed check_nrpe against the authorized agent, verify service status and allowed_hosts, and inspect logs. Review a five-minute cron job only after checks work. Four cases passed: mock process present with real ephemeral TCP listener, closed TCP port, mock missing process, invalid port. No real NRPE session or cron execution.

## Validation

4/4 scoped local cases passed; applicable Bash/Python syntax checked. Original course VM execution not verified.
