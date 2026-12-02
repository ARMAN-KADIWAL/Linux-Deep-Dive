# Lab 18 — Querying and Verifying a Package

Source: Lab 18.pdf; all pages reviewed from the private course folder. Independent implementation with safer defaults and explicit error handling.

## Files

- [verify_package.sh](verify_package.sh)
- [verify_integrity.sh](verify_integrity.sh)

## Run and verify

Run `bash verify_package.sh nginx` and `bash verify_integrity.sh bash httpd nginx` on an RPM system. Compare `yum list installed`, `rpm -qi` and `rpm -V`; changes may be legitimate configuration modifications. The integrity script reports a nonzero status if any check fails. Repository queries are not a version-comparison algorithm. Tests used simulated installed/missing packages and integrity results.

## Validation

Bash syntax passed. 4/4 local execution checks passed (plans, input checks and/or mocked YUM/RPM commands). Real RPM/Apache and original course VM execution not verified. Do not run privileged operations on a production host.
