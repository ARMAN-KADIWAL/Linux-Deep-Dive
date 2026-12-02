#!/bin/bash
set -euo pipefail
case ${1:---plan} in
  --plan) echo 'Debian/Ubuntu candidate: apt update; apt install nagios4 monitoring-plugins nagios-nrpe-plugin';;
  --apply) [[ -t 0 && -z ${SSH_CONNECTION:-} ]] || exit 1
    read -r -p 'Confirm dedicated monitoring VM (yes): ' confirm
    [[ $confirm == yes ]] || exit 1
    sudo apt update
    sudo apt install nagios4 monitoring-plugins nagios-nrpe-plugin
    echo 'Review private web access, account setup and configuration validation before enabling monitoring.';;
  *) exit 2;;
esac
