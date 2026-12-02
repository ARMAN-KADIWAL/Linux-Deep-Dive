# Lab 78 — Setting Up Failover Network

Source: Lab 78.pdf; all pages reviewed from the private course folder. Independent source-based implementation; adaptations and validation scope are recorded below.

## Files

- [interfaces](interfaces)
- [failover-monitor.sh](failover-monitor.sh)
- [failover-monitor.service](failover-monitor.service)

## Run and verify

Configure a dedicated active-backup bond as in Lab 77. The source default-route replacement using a backup NIC's own IP as gateway is incorrect; kernel bonding handles link failover while the logical bond normally retains the route. `bash failover-monitor.sh /proc/net/bonding/bond0 5 10` reports active-slave changes for five samples. Default sample count 0 is continuous; use a positive interval for continuous monitoring. The supplied unit runs the read-only monitor and logs to journald; review its installed path and validate before enabling in a disposable VM. Test a controlled link failure, inspect journal logs and verify private-peer connectivity independently. Three fixture/input cases passed; real bond failover and service deployment pending.

## Validation

3/3 scoped local checks passed. Applicable script syntax checked. Original course VM execution not verified.
