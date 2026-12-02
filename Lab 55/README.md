# Lab 55 — Configuring a DHCP Server

Source: Lab 55.pdf; all pages reviewed from the private course folder. Independent source-based implementation with documented corrections and safety adaptations.

## Files

- [dhcp_auto_setup.sh](dhcp_auto_setup.sh)
- [dhcpd.conf](dhcpd.conf)
- [isc-dhcp-server](isc-dhcp-server)

## Run and verify

Use only a fully isolated host-only VM network with no other DHCP clients; do not bridge it to a shared LAN. The source uses ISC DHCP and the included files are candidates. Check package support in your distribution (ISC DHCP is legacy; a newer platform may use Kea instead). On a compatible VM configure a dedicated server interface with a static address outside the pool. `bash dhcp_auto_setup.sh TEST_NIC` prints the config; `bash dhcp_auto_setup.sh TEST_NIC --validate` invokes dhcpd -t when installed. Review subnet/gateway/DNS and interface binding before manually starting the service in the isolated environment. Test a separate client lease, inspect the lease file and stop the service before reconnecting networks. The script never starts DHCP itself and omits automatic lease deletion. Three local checks passed using mocked dhcpd validation; no actual syntax test by dhcpd or DHCP exchange.

## Validation

3/3 scoped local checks passed; script syntax checked. Original course VM execution not verified.
