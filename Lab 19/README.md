# Lab 19 — Removing Packages with YUM and RPM

Source: Lab 19.pdf; all pages reviewed from the private course folder. Independent implementation with safer defaults and explicit error handling.

## Files

- [remove_yum.sh](remove_yum.sh)
- [remove_rpm.sh](remove_rpm.sh)

## Run and verify

Run `bash remove_yum.sh` and `bash remove_rpm.sh` to view the original package lists without modifying the host. Only in a disposable VM where these packages were installed for this lab, review removals with `--apply`; check dependencies and keep a recovery snapshot. Review `yum autoremove --assumeno` if supported and `yum check`. No forced removal or automatic orphan cleanup. All real removals remain untested.

## Validation

Bash syntax passed. 4/4 local execution checks passed (plans, input checks and/or mocked YUM/RPM commands). Real RPM/Apache and original course VM execution not verified. Do not run privileged operations on a production host.
