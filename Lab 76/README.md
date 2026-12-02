# Lab 76 — Setting Up Teaming Network

Source: Lab 76.pdf; all pages reviewed from the private course folder. Independent source-based implementation; adaptations and validation scope are recorded below.

## Files

- [team0.conf](team0.conf)
- [check_team.sh](check_team.sh)

## Run and verify

Use a compatible distribution with teamd and NetworkManager teaming support (availability varies by version). Review team0.conf as the source-style activebackup/ethtool JSON candidate; use either the supported nmcli team profile or standalone teamd, not competing managers. On an isolated VM attach two spare ports, configure the lab address, verify teamdctl state and `bash check_team.sh team0 TEST_NIC1 TEST_NIC2`. Temporarily disconnect only the dedicated primary test link through the console/hypervisor, inspect team state and private-peer connectivity, then restore it. Two subprocess cases and one JSON parse check passed; teamdctl was mocked and ip queried actual loopback. No team creation or failover tested.

## Validation

3/3 scoped local checks passed. Applicable script syntax checked. Original course VM execution not verified.
