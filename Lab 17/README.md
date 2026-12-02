# Lab 17 — Installing a Package with YUM and RPM

Source: Lab 17.pdf; all pages reviewed from the private course folder. Independent implementation with safer defaults and explicit error handling.

## Files

- [install_package.sh](install_package.sh)

## Run and verify

Run `bash install_package.sh nginx` for a plan. Review package_install.log. On a disposable RPM VM, `bash install_package.sh nginx --apply` attempts YUM; optionally pass an independently verified, trusted signed local RPM as the third argument to allow fallback. The script checks package name, verifies RPM installation and returns errors on failed attempts. `rpm -K` is not a substitute for verifying publisher authenticity. Mock tests covered primary success, fallback and missing fallback.

## Validation

Bash syntax passed. 4/4 local execution checks passed (plans, input checks and/or mocked YUM/RPM commands). Real RPM/Apache and original course VM execution not verified. Do not run privileged operations on a production host.
