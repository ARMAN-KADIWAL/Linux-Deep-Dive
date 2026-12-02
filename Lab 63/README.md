# Lab 63 — Automating Firewall Rules with Scripts

Source: Lab 63.pdf; all pages reviewed from the private course folder. Independent source-based implementation; adaptations and test boundaries are documented below.

## Files

- [block_malicious.sh](block_malicious.sh)

## Run and verify

Feed the script a fixture with one IPv4 peer per line: `bash block_malicious.sh 100 < peers.txt`. The script counts valid addresses above the threshold and flags them for review; high connection counts are not proof of malice. The source's automatic blocking and hourly firewall changes are replaced with an auditable report; no host rules are modified. Review authorized lab traffic and false positives, and schedule the report only after reviewing the input and log paths. Three local fixture/boundary/input tests passed. Actual cron and firewall rules untested.

## Validation

3/3 scoped local checks passed. Script syntax checked. Original course VM execution not verified.
