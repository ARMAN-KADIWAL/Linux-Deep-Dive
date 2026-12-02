# Lab 13 — Setting Up Repositories for YUM

Source: Lab 13.pdf; all pages reviewed from the private course folder. Independent implementation with safer defaults and explicit error handling.

## Files

- [myrepo.repo](myrepo.repo)
- [setup_repo.sh](setup_repo.sh)

## Run and verify

Run `bash setup_repo.sh` for a plan. On an isolated RPM VM stage authorized signed RPMs in `/opt/myrepo`, import their trusted signing key after independently verifying its fingerprint, and place its public key at `/etc/pki/rpm-gpg/RPM-GPG-KEY-myrepo`. Verify signature authenticity, not just digest validity, before running `bash setup_repo.sh --apply`. The script uses createrepo_c; back up any existing repo file before applying. Unlike the source, package signature checks remain enabled in myrepo.repo. Metadata signing is separate and is not configured by this exercise. Real repo creation was not executed; only the plan and config setting were checked.

## Validation

Bash syntax passed. 1/1 local execution checks passed (plan only; repository configuration inspected separately). Real RPM/Apache and original course VM execution not verified. Do not run privileged operations on a production host.
