# Lab 82 — Nagios Installation

Source: Lab 82.pdf; all pages reviewed from the private course folder. Independent source-based implementation; adaptations and validation scope are recorded below.

## Files

- [install_nagios.sh](install_nagios.sh)
- [localhost.cfg](localhost.cfg)

## Run and verify

Use a dedicated private monitoring VM. `bash install_nagios.sh` prints a package-based installation candidate. Review package availability for the chosen distribution before using --apply with console confirmation. This adapts the handout's historical source builds; for a source installation obtain a currently supported Nagios release and matching plugins/NRPE from their official distribution channels, independently verify provenance, follow the installed version's build/user/service instructions and restrict web access. Configure administrative credentials interactively without committing them. The localhost.cfg sample needs the existing linux-server/generic-service templates, a check_nrpe command (see Lab 84), and a local NRPE agent with fixed check_load/check_disk commands. Merge without duplicating objects. Validate the complete config using the installed Nagios binary's -v option before reload, and verify checks from the private web UI. Three plan, invalid-mode and noninteractive refusal cases passed. No actual install, configuration validation or service startup.

## Validation

3/3 scoped local cases passed; applicable Bash/Python syntax checked. Original course VM execution not verified.
