#!/bin/bash
set -euo pipefail
case ${1:---plan} in
  --plan) echo 'apt update; apt install phpmyadmin; a2enconf phpmyadmin; apache2ctl configtest; systemctl reload apache2';;
  --apply) [[ -t 0 && -z ${SSH_CONNECTION:-} ]] || exit 1
    read -r -p 'Confirm private disposable LAMP VM (yes): ' answer
    [[ $answer == yes ]] || exit 1
    sudo apt update
    sudo apt install phpmyadmin
    echo 'Review packaged Apache access restrictions and cookie authentication before enabling access.';;
  *) exit 2;;
esac
