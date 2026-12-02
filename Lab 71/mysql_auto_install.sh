#!/bin/bash
set -euo pipefail
os=${1:-$(. /etc/os-release; echo "$ID")}
case "$os" in
  ubuntu) echo 'apt update; apt install mysql-server; systemctl enable --now mysql';;
  debian) echo 'Check supported MySQL repository or choose MariaDB explicitly';;
  rhel|centos|rocky|almalinux) echo 'dnf install mysql-server; systemctl enable --now mysqld';;
  *) echo 'Unsupported distribution' >&2; exit 2;;
esac
echo 'Review plan on a dedicated VM; run mysql_secure_installation interactively. No embedded password.'
