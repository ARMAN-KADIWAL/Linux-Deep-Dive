#!/bin/bash
set -euo pipefail
echo '=== Active Services ==='
systemctl list-units --type=service --state=running --no-pager
