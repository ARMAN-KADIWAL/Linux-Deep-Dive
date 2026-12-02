# Lab 83 — Installing Pnp4Nagios

Source: Lab 83.pdf; all pages reviewed from the private course folder. Independent source-based implementation; adaptations and validation scope are recorded below.

## Files

- [install_pnp4nagios.sh](install_pnp4nagios.sh)
- [nagios.cfg](nagios.cfg)
- [commands.cfg](commands.cfg)

## Run and verify

Run `bash install_pnp4nagios.sh` for a plan; optionally pass a trusted local source archive and independently verified SHA-256 to check its digest. The script deliberately does not build the historical source automatically. On a dedicated Nagios VM first check PNP4Nagios and installed PHP/RRDtool compatibility. Review the source's configure options, build as an unprivileged user, and install following the supported version's documentation. Review the included nagios.cfg directive fragment and commands.cfg against the installed perfdata processor's supported options; integrate without duplicate definitions. Restrict web access, validate the complete Nagios configuration before reload, verify actual perfdata processing and RRD graphs. Three local plan, genuine SHA-256 match and mismatch cases passed; no PNP4Nagios installation or graph integration tested.

## Validation

3/3 scoped local cases passed; applicable Bash/Python syntax checked. Original course VM execution not verified.
