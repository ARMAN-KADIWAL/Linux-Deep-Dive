# Lab 86 — Adding a Linux Client to Nagios

Source: Lab 86.pdf; all pages reviewed from the private course folder. Independent source-based implementation; adaptations and validation scope are recorded below.

## Files

- [add_nagios_client.sh](add_nagios_client.sh)
- [linux_client.cfg](linux_client.cfg)

## Run and verify

Run `bash add_nagios_client.sh 192.0.2.20 linux_client > candidate.cfg`; replace the example documentation address. The generator includes both PING and disk checks and validates the name/address. Review the new object, ensure unique host/service names and required templates/check commands, install only on an authorized Nagios VM and validate with -v before reload. On the client configure the fixed NRPE checks as in Lab 84. Verify authorized check_nrpe connectivity and service state in the private web interface. Three local checks passed, including byte equality with linux_client.cfg and invalid input refusal. No live client registration.

## Validation

3/3 scoped local cases passed; applicable Bash/Python syntax checked. Original course VM execution not verified.
