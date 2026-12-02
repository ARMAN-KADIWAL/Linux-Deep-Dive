#!/bin/bash
set -euo pipefail
package=${1:-}
[[ $package =~ ^[[:alnum:]][[:alnum:]_.+-]*$ ]] || { echo "Usage: $0 package [--apply]" >&2; exit 2; }
case ${2:---plan} in
    --plan) printf 'Plan: yum install %s (with dependencies)\n' "$package" ;;
    --apply) sudo yum install "$package"; rpm -q "$package" ;;
    *) exit 2 ;;
esac
