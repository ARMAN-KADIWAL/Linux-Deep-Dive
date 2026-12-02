# Lab 32 — Networking with Static IP Address

Source: Lab 32.pdf; all pages reviewed from the private course folder. Independent source-based code with documented adaptations.

## Files

- [01-netcfg.yaml](01-netcfg.yaml)
- [ifcfg-ens33](ifcfg-ens33)
- [static_ip_setup.sh](static_ip_setup.sh)

## Run and verify

Run `bash static_ip_setup.sh ens33 192.168.1.100/24 192.168.1.1 8.8.8.8 > candidate.yaml` in a scratch directory. Validate candidate and adjust the interface, subnet, gateway and DNS to the isolated VM. The fixed example has two DNS entries, the generator accepts one. Modern Netplan uses routes rather than gateway4. The generator validates IPv4 values and never overwrites /etc. On an appropriate console VM use Netplan's generate/try workflow with rollback; legacy ifcfg file is only for systems supporting it. Check ip addr, ip route and private-peer reachability. Five local generation and input cases passed, including parsed YAML. No real apply.

## Verification

5/5 scoped local execution checks passed; Bash syntax passed. Original course VM execution not verified.
