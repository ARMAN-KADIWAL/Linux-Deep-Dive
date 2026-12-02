#!/usr/bin/env bash
set -euo pipefail
workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
(
    cd "$workspace"
    printf '#!/bin/bash\nprintf "maintenance complete\\n"\n' > maintenance.sh; chmod +x maintenance.sh; test "$(./maintenance.sh)" = 'maintenance complete'; printf '15 2 * * * /opt/linux-lab/maintenance.sh\n' > sample.crontab; awk 'NF==6 && $1==15 && $2==2 {ok=1} END{exit !ok}' sample.crontab
)
printf 'PASS: L54\n'
