# Lab 75 — Introduction to Bonding and Teaming

Source: Lab 75.pdf; all pages reviewed from the private course folder. Independent source-based implementation; adaptations and validation scope are recorded below.

## Files

- [setup-bonding.sh](setup-bonding.sh)
- [bonding.service](bonding.service)

## Run and verify

Inspect ip link and identify two spare interfaces on a console-access disposable VM, never the management NIC. `bash setup-bonding.sh TEST_NIC1 TEST_NIC2` generates an active-backup bond plan with link monitoring; review and adapt the address before manually applying on the dedicated network. For persistent NetworkManager configuration create the bond and two port profiles with the syntax supported by your version; confirm ip link and /proc/net/bonding/bond0. The source bonding.service is adapted to run the plan only; it does not persist a bond configuration or change interfaces. Use the installed network manager for actual persistent bonding and verify after an authorized reboot. Bonding is not obsolete merely because teaming exists. Three plan/input checks passed; actual bond creation, persistence and traffic tests pending.

## Validation

3/3 scoped local checks passed. Applicable script syntax checked. Original course VM execution not verified.
