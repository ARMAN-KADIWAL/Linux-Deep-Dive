# Lab 58 — Configuring Iptables and Firewalld

Source: Lab 58.pdf; all pages reviewed from the private course folder. Independent source-based implementation with documented corrections and safety adaptations.

## Files

- [configure_firewalld.sh](configure_firewalld.sh)

## Run and verify

Run `bash configure_firewalld.sh TEST_NIC lab-private` for a review-only plan; pre-create a dedicated zone on a private console VM and verify the interface is not used for management. The plan corrects the source's interface assignment option to --change-interface. Add HTTP/HTTPS and block only echo-request on the dedicated zone, then verify and roll back. For the original iptables exercise inspect iptables -L -v in a disposable network namespace, test a narrowly scoped SSH accept rule and echo-request drop rule against a controlled peer, inspect counters, remove the exact rules afterward. Do not flush existing tables or persist global ICMP drops. Three generation/validation cases passed; actual iptables/firewalld operations untested.

## Validation

3/3 scoped local checks passed; script syntax checked. Original course VM execution not verified.
