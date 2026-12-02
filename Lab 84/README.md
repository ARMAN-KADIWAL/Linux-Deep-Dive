# Lab 84 — Installing NRPE Agent

Source: Lab 84.pdf; all pages reviewed from the private course folder. Independent source-based implementation; adaptations and validation scope are recorded below.

## Files

- [install_nrpe.sh](install_nrpe.sh)
- [nrpe.cfg](nrpe.cfg)
- [client.cfg](client.cfg)
- [commands.cfg](commands.cfg)

## Run and verify

On a private agent VM run `bash install_nrpe.sh 192.168.1.10 ubuntu` (replace the example with your authorized monitoring server address). It emits allowed_hosts and disables remote command arguments rather than enabling dont_blame_nrpe=1. Review distro package names and install the agent/plugins manually in the VM. Merge the nrpe.cfg candidate and adapt fixed plugin paths to the installed distribution. Restrict TCP 5666 to the authorized monitoring server, review TLS configuration, and use the correct service name. On the monitoring VM adapt client.cfg and commands.cfg, avoid duplicate definitions, validate complete Nagios configuration and test check_nrpe with predefined commands check_load and check_disk. Four local generation/input tests passed. No actual NRPE installation, TLS session or remote plugin execution.

## Validation

4/4 scoped local cases passed; applicable Bash/Python syntax checked. Original course VM execution not verified.
