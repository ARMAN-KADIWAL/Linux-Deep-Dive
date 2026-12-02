#!/bin/bash
set -euo pipefail
# Only the dedicated lab logs directory under the user's home.
dir="$HOME/linux-lab54/logs"; mode=${1:---plan}
[[ -d $dir && ! -L $HOME/linux-lab54 && ! -L $dir && -O $dir ]] || exit 1
[[ $(realpath "$dir") == "$(realpath "$HOME")/linux-lab54/logs" ]] || exit 1
case $mode in
    --plan) find "$dir" -maxdepth 1 -type f -name '*.log' -mtime +7 -print;;
    --apply) find "$dir" -maxdepth 1 -type f -name '*.log' -mtime +7 -print -delete;;
    *) exit 2;;
esac
