# Lab 74 — Basic Configuration and Real-world Scenario of Squid

Source: Lab 74.pdf; all pages reviewed from the private course folder. Independent source-based implementation; adaptations and validation scope are recorded below.

## Files

- [squid_logrotate.sh](squid_logrotate.sh)
- [squid.conf](squid.conf)

## Run and verify

The included squid.conf retains the source 4000 MB cache, 256 MB object limit and refresh pattern; uses one worker rather than assuming four workers improve performance or suit the selected cache backend. Review capacity and version support, use squid -k parse and the installed management interface to inspect cache performance. Filter sample access logs by the exact client field rather than loose substring matching. `work=$(mktemp -d /tmp/squid-lab-XXXXXXXX)` creates a scratch folder; create inactive access.log and cache.log fixtures, then `bash squid_logrotate.sh "$work"`. The script creates compressed verified copies with unique names and deliberately retains originals. It is not a live rotation implementation. For actual daemon log rotation, use the supported Squid rotation command/package logrotate policy in an authorized VM, verify reopened logs, and schedule only after review. Three local checks passed including decompressed byte comparisons and refusal of system paths; live Squid caching, rotation and cron pending.

## Validation

3/3 scoped local checks passed. Applicable script syntax checked. Original course VM execution not verified.
