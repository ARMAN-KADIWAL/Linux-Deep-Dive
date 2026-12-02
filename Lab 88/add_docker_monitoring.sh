#!/bin/bash
set -euo pipefail
# Explicit list, including stopped containers; no live config overwrite.
(($# > 0)) || exit 2
for name in "$@"; do [[ $name =~ ^lab-[a-zA-Z0-9][a-zA-Z0-9_.-]{0,63}$ ]] || exit 2; done
cat <<'EOF'
define host {
    use linux-server
    host_name docker-host
    alias Docker Host
    address 127.0.0.1
}
EOF
for name in $(printf '%s\n' "$@" | sort -u); do
cat <<EOF
define service {
    use generic-service
    host_name docker-host
    service_description Docker Container: $name
    check_command check_docker!$name
}
EOF
done
