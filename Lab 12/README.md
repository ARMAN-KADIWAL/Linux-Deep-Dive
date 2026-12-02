# Lab 12 — Managing Package Dependencies with YUM

Source: Lab 12.pdf; all pages reviewed from the private course folder. Independent implementation with safer defaults and explicit error handling.

## Files

- [install_pkg.sh](install_pkg.sh)

## Run and verify

Run `bash install_pkg.sh httpd` for a plan, or add `--apply` in a disposable RPM VM. Inspect `yum repolist`, `yum repoinfo` for an enabled repo and `yum deplist nginx` where supported (or the distribution's DNF repoquery equivalent). Check installation with `rpm -q httpd`. Failed transactions return nonzero.

## Validation

Bash syntax passed. 3/3 local execution checks passed (plans, input checks and/or mocked YUM/RPM commands). Real RPM/Apache and original course VM execution not verified. Do not run privileged operations on a production host.
