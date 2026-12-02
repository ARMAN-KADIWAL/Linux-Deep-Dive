#!/bin/bash
set -euo pipefail
read -r -p 'Package or keyword: ' search_term
[[ $search_term =~ ^[[:alnum:]][[:alnum:]_.+\ -]*$ ]] || { echo 'Invalid or empty search' >&2; exit 2; }
read -r -p '1. Search  2. Detailed information: ' option
case $option in
    1) yum search "$search_term" ;;
    2) yum info "$search_term" ;;
    *) echo 'Invalid option' >&2; exit 2 ;;
esac
