# Lab 20 — Compiling Software from Source Code

Source: Lab 20.pdf; all pages reviewed from the private course folder. Independent implementation with safer defaults and explicit error handling.

## Files

- [install_apache.sh](install_apache.sh)

## Run and verify

Obtain a supported Apache HTTP Server source tarball from the official Apache distribution site and independently verify its published signature or SHA-256 checksum. The source handout's 2.4.57 example is historical, not a current-version recommendation. Install GCC, make, tar, APR/APR-util and PCRE2 development dependencies as required by that release on a disposable VM. Run `bash install_apache.sh /path/to/httpd.tar.gz VERIFIED_SHA256 "$HOME/apache-lab-install"` with a new writable install prefix. The script verifies the checksum, extracts into a temporary directory, configures, builds, installs without sudo and calls httpd -v. Only a trusted archive should be used. Locally GCC/make successfully built an original minimal C fixture with the same configure/install interface; incorrect checksum was rejected. Actual Apache download, build and service execution remain untested.

## Validation

Bash syntax passed. 2/2 local execution checks passed (actual local C fixture and checksum rejection). Real RPM/Apache and original course VM execution not verified. Do not run privileged operations on a production host.
