# Lab 30 — Configuring Networking in Linux

Source: Lab 30.pdf; all pages reviewed from the private course folder. Source-based independent implementation with documented safety and correctness adaptations.

## Files

- [dhcp/01-netcfg.yaml](dhcp/01-netcfg.yaml)
- [dhcp/ifcfg-ens33](dhcp/ifcfg-ens33)
- [static/01-netcfg.yaml](static/01-netcfg.yaml)
- [static/ifcfg-ens33](static/ifcfg-ens33)

## Run and verify

Two variants for each original configuration filename are in dhcp/ and static/; use exactly one per platform. Inspect `ip a`, `ip route`, resolver and current manager first. Example ens33, IP, gateway and DNS values come from the source and are not universal. In a disposable console VM adapt them to the dedicated test NIC and subnet; on Netplan systems validate with `netplan generate` and use rollback-capable `netplan try`, then check address/route and private-peer ping. For legacy RHEL ifcfg use only where supported; otherwise use NetworkManager's native configuration. The static Netplan config uses a default route rather than deprecated gateway4. Preserve the management interface and do not blindly restart networking. Two local checks parsed DHCP and static YAML and verified corresponding ifcfg values. Netplan schema validation, DHCP lease, route apply and real connectivity are untested.

## Verification

2/2 scoped local checks passed. Script syntax or configuration structure checked where applicable. Original course VM completion is not independently verified.
