# Lab 15 — Searching for Packages with YUM

Source: Lab 15.pdf; all pages reviewed from the private course folder. Independent implementation with safer defaults and explicit error handling.

## Files

- [search_package.sh](search_package.sh)

## Run and verify

Run `bash search_package.sh`, type nginx or a keyword and select 1 or 2. Read-only operations use yum search or yum info; invalid input and options return errors. A real RPM VM with configured repositories is required to obtain actual package metadata. Search and info dispatch were tested with a mock.

## Validation

Bash syntax passed. 4/4 local execution checks passed (plans, input checks and/or mocked YUM/RPM commands). Real RPM/Apache and original course VM execution not verified. Do not run privileged operations on a production host.
