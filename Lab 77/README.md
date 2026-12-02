# Lab 77 — Introduction to Failover

Source: Lab 77.pdf; all pages reviewed from the private course folder. Independent source-based implementation; adaptations and validation scope are recorded below.

## Files

- [interfaces](interfaces)
- [failover_test.sh](failover_test.sh)

## Run and verify

Use two dedicated NICs and active-backup bonding in a disposable VM; the included interfaces file is a legacy ifupdown candidate and not a universal NetworkManager config. Save `cat /proc/net/bonding/bond0 > before.txt`, then manually simulate failure of the currently active dedicated test link, save the same status to after.txt, and use `bash failover_test.sh before.txt after.txt`. The script parses the actual Currently Active Slave field, compares values, and refuses missing or None active interfaces. Verify traffic to a private peer independently and restore the link. Three fixture checks passed; live network failure and recovery pending.

## Validation

3/3 scoped local checks passed. Applicable script syntax checked. Original course VM execution not verified.
