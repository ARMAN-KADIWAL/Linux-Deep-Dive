#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    apt-cache show bash > package; grep -m1 '^Package: bash$' package; dpkg-query -W bash; apt-get -s install bash > plan; test -s plan
)
printf 'PASS: F21\n'
