#!/bin/bash
set -euo pipefail
printf 'File System Report: %s\n' "$(date)"
lsblk -f
printf '\nFile system types summary:\n'
lsblk -ln -o NAME,FSTYPE | awk 'NF>=2 {print $1 " - " $2}'
