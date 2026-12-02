# Lab 14 — Installing, Removing, and Updating Packages with YUM

Source: Lab 14.pdf; all pages reviewed from the private course folder. Independent implementation with safer defaults and explicit error handling.

## Files

- [packages.txt](packages.txt)
- [package_manager.sh](package_manager.sh)

## Run and verify

Run `bash package_manager.sh` to inspect all three packages in packages.txt. On a disposable VM, add `--apply` to review actual install and update transactions. Practice `yum search`, `rpm -q`, `yum check-update` (100 can mean available updates) and reviewed removal of lab-added packages. For the source cron exercise schedule the default plan with absolute paths and a writable log, and inspect cron output. Do not schedule automatic package modifications. Cron was not installed or tested.

## Validation

Bash syntax passed. 4/4 local execution checks passed (plans, input checks and/or mocked YUM/RPM commands). Real RPM/Apache and original course VM execution not verified. Do not run privileged operations on a production host.
