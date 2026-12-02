#!/bin/bash
set -euo pipefail
case ${1:---plan} in
  --plan) echo 'Plan: certbot renew --dry-run; review deploy hook: systemctl reload apache2';;
  --dry-run) certbot renew --dry-run;;
  *) exit 2;;
esac
