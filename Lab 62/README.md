# Lab 62 — Securing the SSH Protocol

Source: Lab 62.pdf; all pages reviewed from the private course folder. Independent source-based implementation; adaptations and test boundaries are documented below.

## Files

- [secure_ssh.sh](secure_ssh.sh)
- [sshd_config](sshd_config)

## Run and verify

Generate a dedicated Ed25519 key using ssh-keygen in a private two-VM lab, verify host fingerprints, and establish a working key login before disabling passwords. `bash secure_ssh.sh > candidate.conf` generates the same directives as the included snippet. Review existing configuration, includes, Match blocks and effective sshd -T settings; validate with sshd -t before reloading. Keep console recovery and a second successful session. Source's invalid MAC line, obsolete Protocol directive and blanket UsePAM no have been omitted; use supported distribution cryptographic policy. Test permitted key access and rejected password/root authentication on your own test server. One exact candidate comparison passed. Live sshd validation and authentication untested.

## Validation

1/1 scoped local checks passed. Script syntax checked. Original course VM execution not verified.
