# Lab 69 — SSL Certificates in a Real-world Scenario

Source: Lab 69.pdf; all pages reviewed from the private course folder. Independent source-based implementation; adaptations and test boundaries are documented below.

## Files

- [example.com-le-ssl.conf](example.com-le-ssl.conf)
- [example.com.conf](example.com.conf)
- [ssl_auto_renew.sh](ssl_auto_renew.sh)

## Run and verify

Own and control the domain before any certificate request; example.com is a placeholder. Install Certbot and the Apache integration on a dedicated VM, review DNS and challenge prerequisites and the CA staging workflow before production issuance. The two included configs illustrate TLS and HTTP redirect; review the real certificate paths and Apache configuration. `bash ssl_auto_renew.sh` prints a renewal plan, `--dry-run` invokes Certbot's renewal test (only for your configured domains). Review the actual deploy hook and service/timer before scheduling; a successful command alone does not mean a certificate was renewed. Three local plan/mock/input checks passed; no actual Certbot issuance, renewal, DNS challenge or redirect deployment. The missing page-3 script was confirmed directly from the source page image.

## Validation

3/3 scoped local checks passed. Script syntax checked. Original course VM execution not verified.
