# Lab 6 — Permissions and User Management

Source: Lab 6.pdf, reviewed in full from the private course folder. Independent source-based implementation; fixes and limitations are recorded below.

## Files

- [create_users.sh](create_users.sh)

## Run and validation

Run `bash create_users.sh` to view the plan. On a disposable Ubuntu VM only, `sudo bash create_users.sh --apply` creates the test account, prompts for a password and creates the data directory. Test chmod/chown/chgrp against a scratch file. Account creation, password and sudo-group exercises are not executed locally. Remove only accounts created in your VM.

Run in the lab directory or a temporary copy. Generated outputs and secrets should not be committed.
