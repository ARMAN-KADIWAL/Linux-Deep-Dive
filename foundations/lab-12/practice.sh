#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    printf '#!/bin/bash\nprintf "Hello Linux\\n"\n' > hello.sh; chmod +x hello.sh; test "$(./hello.sh)" = 'Hello Linux'; bash -n hello.sh
)
printf 'PASS: F12\n'
