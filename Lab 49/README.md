# Lab 49 — Time Synchronization with Chrony

Source: Lab 49.pdf; all pages reviewed from the private course folder. Independent source-based implementation with documented safety adaptations.

## Files

- [chrony.conf](chrony.conf)
- [chrony_sync.sh](chrony_sync.sh)

## Run and verify

Install Chrony using the distribution package manager in a disposable VM. The included chrony.conf is a fragment retaining the source's US NTP pool example, not a complete config. Review existing sources and use authorized appropriate NTP servers for your region. Validate configuration and restart only the VM service. Run `bash chrony_sync.sh chrony` (Ubuntu) or `bash chrony_sync.sh chronyd` (RHEL); add --start explicitly if necessary. waitsync specifies 30 attempts and a one-second interval; success is printed only after successful commands. Check tracking and sources -v; the source's @reboot cron exercise can be reviewed in a VM after confirming service ordering, or use the systemd service's normal boot activation. Four mock success/failure/invalid-input cases passed. No live NTP sync, service start or reboot cron tested.

## Validation

Bash syntax passed; 4/4 scoped local checks passed. Original course VM execution not verified.
