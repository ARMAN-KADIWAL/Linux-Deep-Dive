# Lab 16 — Using RPM Commands for Package Management

Source: Lab 16.pdf; all pages reviewed from the private course folder. Independent implementation with safer defaults and explicit error handling.

## Files

- [package_manager.sh](package_manager.sh)

## Run and verify

Use `bash package_manager.sh install /path/to/trusted.rpm` and `bash package_manager.sh remove package-name` to view plans. In a disposable RPM VM, verify the RPM's publisher and signature with a trusted key before adding `--apply`; `rpm -K` alone is not proof of publisher authenticity. Query with `rpm -qa`, `rpm -q` and `rpm -qi`. No dependency bypass is used; removal tests dependencies before applying. Real RPM transactions were not executed.

## Validation

Bash syntax passed. 4/4 local execution checks passed (plans, input checks and/or mocked YUM/RPM commands). Real RPM/Apache and original course VM execution not verified. Do not run privileged operations on a production host.
