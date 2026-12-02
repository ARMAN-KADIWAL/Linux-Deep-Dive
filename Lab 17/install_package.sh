#!/bin/bash
set -euo pipefail
package=${1:-}; mode=${2:---plan}; rpm_file=${3:-}
[[ $package =~ ^[[:alnum:]][[:alnum:]_.+-]*$ ]] || { echo 'Invalid package name' >&2; exit 2; }
[[ $mode == --plan || $mode == --apply ]] || exit 2
LOG_FILE=${LOG_FILE:-package_install.log}
log_message() { printf '%s - %s\n' "$(date '+%F %T')" "$*" | tee -a "$LOG_FILE"; }
if [[ $mode == --plan ]]; then log_message "PLAN: install $package via YUM; optional trusted local RPM fallback"; exit 0; fi
if sudo yum install "$package" >> "$LOG_FILE" 2>&1; then
    rpm -q "$package" >> "$LOG_FILE" 2>&1
    log_message "SUCCESS: $package installed via YUM"
else
    log_message 'ERROR: YUM installation failed'
    [[ -n $rpm_file && -f $rpm_file && $rpm_file == *.rpm ]] || { log_message 'ERROR: no explicit local RPM'; exit 1; }
    rpm -K -- "$rpm_file" >> "$LOG_FILE" 2>&1
    [[ $(rpm -qp --queryformat '%{NAME}' -- "$rpm_file") == "$package" ]] || { log_message 'ERROR: package name mismatch'; exit 1; }
    if sudo rpm -ivh -- "$rpm_file" >> "$LOG_FILE" 2>&1; then
        rpm -q "$package" >> "$LOG_FILE" 2>&1
        log_message "SUCCESS: $package installed via RPM"
    else
        log_message 'ERROR: RPM installation failed'; exit 1
    fi
fi
