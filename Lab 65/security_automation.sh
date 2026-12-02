#!/bin/bash
set -euo pipefail
# Read-only inventory; no firewall, baseline or SSH modifications.
for tool in ufw clamscan rkhunter auditctl fail2ban-client; do
    if command -v "$tool" >/dev/null; then printf '%s available\n' "$tool"; else printf '%s missing\n' "$tool"; fi
done
ss -tuln
printf 'Review the firewall, scan logs, audit rules and SSH candidate before applying changes.\n'
