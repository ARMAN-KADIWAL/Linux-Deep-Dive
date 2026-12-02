# Lab 68 — Configuring Apache with SSL

Source: Lab 68.pdf; all pages reviewed from the private course folder. Independent source-based implementation; adaptations and test boundaries are documented below.

## Files

- [default-ssl.conf](default-ssl.conf)
- [renew_ssl.sh](renew_ssl.sh)

## Run and verify

Run `bash renew_ssl.sh NEW_DIRECTORY localhost` to generate a fresh RSA self-signed certificate with DNS SAN, verify hostname/trust and protect the private key. The directory must not exist; review and install only the chosen certificate/key into a dedicated Apache VM configuration. The default-ssl.conf is an example for Debian Apache; enable required modules, check apache2ctl configtest and reload only after validation. Do not bypass TLS verification: trust the lab certificate explicitly with curl --cacert. The source annual schedule is not installed; rotate before expiration and manage trust changes. Four checks passed: real OpenSSL generation/hostname verification, existing-directory refusal, private-key mode and real Apache HTTPS request on port 18443. The temporary test config used the generated certificate; the supplied system-path snippet itself was not deployed. No private keys committed.

## Validation

4/4 scoped local checks passed. Script syntax checked. Original course VM execution not verified.
