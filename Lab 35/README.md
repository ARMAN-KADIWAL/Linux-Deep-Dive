# Lab 35 — Checking Basic Connectivity

Source: Lab 35.pdf; all pages reviewed from the private course folder. Independent source-based code with documented adaptations.

## Files

- [connectivity_checker.sh](connectivity_checker.sh)

## Run and verify

Run `bash connectivity_checker.sh localhost` or supply an authorized lab peer. Source defaults are retained when no hosts are supplied. An ICMP failure is not proof that the host is down. The script returns nonzero if any check fails and uses a bounded wait. Compare `traceroute TEST_HOST` and `traceroute -n TEST_HOST` on an authorized lab network. Three mock cases passed; real loopback ping was blocked by the container's socket permissions. No real connectivity result claimed.

## Verification

3/3 scoped local execution checks passed; Bash syntax passed. Original course VM execution not verified.
