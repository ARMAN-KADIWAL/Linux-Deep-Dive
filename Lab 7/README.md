# Lab 7 — Introduction to Bash Shell Scripting

Source: Lab 7.pdf, reviewed in full from the private course folder. Independent source-based implementation; fixes and limitations are recorded below.

## Files

- [hello.sh](hello.sh)
- [set_hostname.sh](set_hostname.sh)
- [add_user.sh](add_user.sh)
- [system_update.sh](system_update.sh)

## Run and validation

Run `bash hello.sh`, `bash hello.sh variables`, `bash hello.sh admin`, `bash hello.sh guest`, `bash hello.sh loop`. The four source variants of hello.sh are selectable within one file. Hostname, add-user and update scripts default to plan/simulation; all three default paths ran locally. Use --apply only on a disposable VM with root, after snapshot/review. Restore hostname and remove only test accounts. Source cron example needs review; unattended upgrades are not installed or tested.

Run in the lab directory or a temporary copy. Generated outputs and secrets should not be committed.
