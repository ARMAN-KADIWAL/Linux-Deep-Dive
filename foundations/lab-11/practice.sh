#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    export LAB_MODE=training; bash -c 'test "$LAB_MODE" = training'; unset LAB_MODE; bash -c 'test -z "${LAB_MODE+x}"'
)
printf 'PASS: F11\n'
