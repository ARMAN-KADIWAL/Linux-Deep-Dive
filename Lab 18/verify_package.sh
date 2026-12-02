#!/bin/bash
set -euo pipefail
package=${1:-}
[[ $package =~ ^[[:alnum:]][[:alnum:]_.+-]*$ ]] || { echo "Usage: $0 package" >&2; exit 2; }
if rpm -q "$package"; then
    rpm -q --queryformat 'Installed version: %{VERSION}-%{RELEASE}\n' "$package"
    yum info available "$package"
else
    echo "$package is NOT installed" >&2; exit 1
fi
