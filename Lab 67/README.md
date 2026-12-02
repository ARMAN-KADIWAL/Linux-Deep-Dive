# Lab 67 — Setting Up a Basic Apache Server

Source: Lab 67.pdf; all pages reviewed from the private course folder. Independent source-based implementation; adaptations and test boundaries are documented below.

## Files

- [deploy_test.sh](deploy_test.sh)
- [index.html](index.html)

## Run and verify

Install Apache in a disposable VM; create a dedicated empty document root and configure Apache to serve it on a private or loopback listener. `bash deploy_test.sh DOCUMENT_ROOT PORT` copies the page without overwriting an existing index and checks the local HTTP response. Use a writable dedicated directory, not recursive permission changes to /var/www. Three checks passed with an actual isolated Apache process: configuration syntax, served page and overwrite refusal. The test used a temporary configuration and port 18080, not a production systemd service.

## Validation

3/3 scoped local checks passed. Script syntax checked. Original course VM execution not verified.
