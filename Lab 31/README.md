# Lab 31 — Networking with DHCP

Source: Lab 31.pdf; all pages reviewed from the private course folder. Independent source-based code with documented adaptations.

## Files

- [ifcfg-ens33](ifcfg-ens33)
- [interfaces](interfaces)
- [renew_dhcp.sh](renew_dhcp.sh)

## Run and verify

Inspect `ip a` and use `bash renew_dhcp.sh eth0` to inspect the selected NIC and generate release/renew commands. This script deliberately does not renew a live lease. The interfaces and ifcfg examples preserve the handout's two platform styles; apply only through the network manager actually installed. In an isolated VM with a working DHCP server and console, review the configuration and use `sudo dhclient -r TEST_NIC`, then `sudo dhclient -1 TEST_NIC` only for an independently dhclient-managed disposable NIC; otherwise renew through the installed manager. Inspect the applicable lease file and `ip addr show dev TEST_NIC`; test connectivity to the private peer. Do not release the management lease or restart shared networking. Real ip inventory and two negative-input checks passed; DHCP renewal is untested.

## Verification

3/3 scoped local execution checks passed; Bash syntax passed. Original course VM execution not verified.
