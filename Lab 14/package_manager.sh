#!/bin/bash
set -euo pipefail
mode=${1:---plan}
file=${2:-$(dirname "$0")/packages.txt}
[[ $mode == --plan || $mode == --apply ]] || exit 2
[[ -r $file ]] || { echo "Missing $file" >&2; exit 1; }
while IFS= read -r package || [[ -n $package ]]; do
    [[ -z $package || $package == \#* ]] && continue
    [[ $package =~ ^[[:alnum:]][[:alnum:]_.+-]*$ ]] || { echo 'Invalid package' >&2; exit 2; }
    if [[ $mode == --apply ]]; then
        sudo yum install "$package"
        sudo yum update "$package"
        rpm -q "$package"
    else
        printf 'Plan: install and update %s\n' "$package"
    fi
done < "$file"
