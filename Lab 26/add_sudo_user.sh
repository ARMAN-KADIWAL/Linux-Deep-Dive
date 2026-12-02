#!/bin/bash
set -euo pipefail
read -r -p 'Test username: ' username
[[ $username =~ ^[a-z_][a-z0-9_-]*$ && $username != root ]] || exit 2
read -r -p 'Full access in disposable VM? (y/n): ' full
case $full in
    y) rule="$username ALL=(ALL:ALL) ALL" ;;
    n) rule="$username ALL=(root) /usr/bin/apt update" ;;
    *) exit 2 ;;
esac
# Produce a reviewable candidate. Never write to the real sudoers file.
output=$(mktemp ./sudoers-candidate.XXXXXX)
printf '%s\n' "$rule" > "$output"
chmod 0440 "$output"
visudo -cf "$output"
printf 'Validated candidate: %s (not installed)\n' "$output"
