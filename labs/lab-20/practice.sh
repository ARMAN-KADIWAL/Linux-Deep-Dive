#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    printf '#include <stdio.h>\nint main(void){puts("source build OK");return 0;}\n' > main.c; printf 'all:\n\t$(CC) -Wall -Wextra -o demo main.c\n' > Makefile; make; test "$(./demo)" = 'source build OK'
)
printf 'PASS: L20\n'
