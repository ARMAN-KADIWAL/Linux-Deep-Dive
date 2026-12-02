#!/bin/bash
set -euo pipefail
umask 077
printf 'Cron job executed at %s\n' "$(date -u +%FT%TZ)" >> "${1:-$HOME/cron_test.log}"
