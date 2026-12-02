# Lab 61 — Scanning and Dealing with Open Ports

Source: Lab 61.pdf; all pages reviewed from the private course folder. Independent source-based implementation; adaptations and test boundaries are documented below.

## Files

- [port_scanner.sh](port_scanner.sh)

## Run and verify

Use `ss -tuln` or `netstat -tuln` to inspect local listeners. With nmap installed, `bash port_scanner.sh 127.0.0.1 scan_results.txt` scans a limited set of local TCP ports. The source's arbitrary remote scan and automatic firewall modification are replaced by localhost-only scanning and a review note. In an authorized VM compare listening ports with results and review removal of unnecessary services and narrowly scoped firewall rules. Two local checks: real ss inventory with mocked nmap, and rejection of remote target. Actual nmap scan/firewall enforcement untested.

## Validation

2/2 scoped local checks passed. Script syntax checked. Original course VM execution not verified.
