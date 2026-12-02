# Lab 38 — Ifup and Ifdown Commands

Source: Lab 38.pdf; all pages reviewed from the private course folder. Independent source-based code with documented adaptations.

## Files

- [network_manager.sh](network_manager.sh)

## Run and verify

Run `bash network_manager.sh eth0` to inspect administrative UP flags and select a safe action plan. Operational UNKNOWN does not necessarily mean administratively down. On a console-access disposable VM with ifupdown and a dedicated configured test NIC, manually execute the reviewed ifdown/ifup action, inspect `ip link show`, `ip addr show` and ifconfig if installed, then restore its original state. No automatic toggle on the host. Three mock cases cover up, down and absent interface.

## Verification

3/3 scoped local execution checks passed; Bash syntax passed. Original course VM execution not verified.
