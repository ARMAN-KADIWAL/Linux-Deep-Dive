#!/bin/bash
set -euo pipefail
domain=${1:-}; stage=${2:-}
[[ $domain =~ ^[a-z0-9]([a-z0-9-]*[a-z0-9])?\.test$ && -n $stage && ! -e $stage && ! -L $stage ]] || exit 2
mkdir -p "$stage/public_html"
printf '<h1>Welcome to %s</h1>\n' "$domain" > "$stage/public_html/index.html"
cat > "$stage/$domain.conf" <<EOF
<VirtualHost *:80>
    ServerName $domain
    ServerAlias www.$domain
    DocumentRoot /var/www/$domain/public_html
    ErrorLog \${APACHE_LOG_DIR}/$domain-error.log
    CustomLog \${APACHE_LOG_DIR}/$domain-access.log combined
</VirtualHost>
EOF
printf 'Candidate files: %s\n' "$stage"
