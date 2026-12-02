# Lab 36 — Configuring Static Route

Source: Lab 36.pdf; all pages reviewed from the private course folder. Independent source-based code with documented adaptations.

## Files

- [interfaces-route.conf](interfaces-route.conf)
- [route-eth0](route-eth0)
- [static_route_manager.sh](static_route_manager.sh)

## Run and verify

Run `bash static_route_manager.sh` for plans. In an independently verified isolated namespace named lab-test with valid private peers, use `bash static_route_manager.sh lab-test`. Existing exact-prefix routes are not replaced. Check `ip -n lab-test route show` and remove only the added routes when done. For persistence, adapt the ifupdown stanza or legacy route file to the installed network manager; do not restart shared networking. Four local plan, namespace validation, add and existing-route mock cases passed; no live routing or persistent deployment.

## Verification

4/4 scoped local execution checks passed; Bash syntax passed. Original course VM execution not verified.
