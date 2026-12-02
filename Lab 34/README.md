# Lab 34 — Setting Up Gateway Address

Source: Lab 34.pdf; all pages reviewed from the private course folder. Independent source-based code with documented adaptations.

## Files

- [configure_gateway.sh](configure_gateway.sh)

## Run and verify

Run `bash configure_gateway.sh eth0 192.168.1.1` for a plan. For the actual exercise prepare an isolated private network namespace named lab-test with a dedicated NIC and reachable test gateway, then pass `lab-test` as the third argument; the script confines route commands to that namespace. A name prefix alone does not establish isolation, so verify the topology first. Inspect routes and ping the private gateway; remove only the added route afterward. Compare legacy route -n if installed. Four local checks cover plan, invalid address, rejected non-lab namespace and mocked command dispatch. Live route and ping untested.

## Verification

4/4 scoped local execution checks passed; Bash syntax passed. Original course VM execution not verified.
