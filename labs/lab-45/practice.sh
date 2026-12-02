#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    printf 'tmpfs /mnt/demo tmpfs defaults,noauto 0 0\n' > fstab.sample; mkdir -p mnt; sed -i "s|/mnt/demo|$PWD/mnt|" fstab.sample; findmnt --verify --tab-file fstab.sample
)
printf 'PASS: L45\n'
