# Lab 57 — Introduction to Firewall

Source: Lab 57.pdf; all pages reviewed from the private course folder. Independent source-based implementation with documented corrections and safety adaptations.

## Files

- [configure_firewalld.sh](configure_firewalld.sh)
- [configure_ufw.sh](configure_ufw.sh)

## Run and verify

Understand packet filtering, connection tracking and firewall zones. Run `bash configure_ufw.sh CLIENT_CIDR` with your authorized private /24 or narrower network and `bash configure_firewalld.sh lab-private` for review-only command plans. On an isolated console VM inspect existing rules, preserve management access, and create the intended dedicated firewalld zone before adding SSH/HTTP/HTTPS. The UFW plan places reviewed allow rules before enabling the firewall. Apply only the relevant platform's commands manually, verify permitted and denied connections from private peers, and undo only the test rules. Do not reset the host firewall. Four local generation/input cases passed; live packet filtering pending.

## Validation

4/4 scoped local checks passed; script syntax checked. Original course VM execution not verified.
