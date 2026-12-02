# Lab 70 — Configuring Virtual Hosts on Apache

Source: Lab 70.pdf; all pages reviewed from the private course folder. Independent source-based implementation; adaptations and test boundaries are documented below.

## Files

- [create_vhost.sh](create_vhost.sh)
- [site1/index.html](site1/index.html)
- [site1.conf](site1.conf)
- [site2/index.html](site2/index.html)
- [site2.conf](site2.conf)

## Run and verify

Use reserved .test names rather than .local, which can conflict with multicast DNS. The two source-style site files and index pages represent distinct document roots. `bash create_vhost.sh newsite.test NEW_STAGE_DIRECTORY` creates a staged HTML page and candidate config without writing to /etc/hosts or Apache's system config. Review and copy to the intended test VM paths, check Apache syntax, enable the sites and reload. Use a local Host header or curl --resolve to test without editing hosts. Five local checks passed: real Apache routed both hostnames to their distinct pages using a temporary configuration, candidate generation, existing staging refusal and invalid-domain rejection. No system Apache deployment or hosts-file change.

## Validation

5/5 scoped local checks passed. Script syntax checked. Original course VM execution not verified.
