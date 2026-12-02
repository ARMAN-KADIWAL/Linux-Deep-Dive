#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    printf 'Configured shell: %s\n' "${SHELL:-unknown}"; cat /etc/shells; bash -c 'test -n "$BASH_VERSION"'; sh -c 'printf "POSIX shell works\n"'
)
printf 'PASS: F10\n'
