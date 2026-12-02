# Lab 3 — Working with File Management Tools

Source: Lab 3.pdf, reviewed in full from the private course folder. Independent source-based implementation; fixes and limitations are recorded below.

## Files

- [backup_script.sh](backup_script.sh)

## Run and validation

Create sample .txt and .log files in a scratch directory and run `bash backup_script.sh`. List the archive with `tar -tzf backups/backup_*.tar.gz` (one archive at a time) and restore into an empty directory. Test find by name and size on scratch files. Local archive contents matched both fixtures. Empty source is handled.

Run in the lab directory or a temporary copy. Generated outputs and secrets should not be committed.
