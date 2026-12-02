# Lab 11 — Introduction to YUM Package Manager

Source: Lab 11.pdf; all pages reviewed from the private course folder. Independent implementation with safer defaults and explicit error handling.

## Files

- [package_manager.sh](package_manager.sh)

## Run and verify

Run `bash package_manager.sh` and enter nginx for a plan. On a disposable RPM VM inspect `yum --version`, `yum repolist` and `yum search nginx`; then use `bash package_manager.sh --apply` only after reviewing the update and installation transactions. Verify with `rpm -q nginx` and `nginx -v`; remove only a package installed for the exercise. Unlike `which`, RPM queries verify package installation even when its name differs from an executable.

## Validation

Bash syntax passed. 3/3 local execution checks passed (plans, input checks and/or mocked YUM/RPM commands). Real RPM/Apache and original course VM execution not verified. Do not run privileged operations on a production host.
