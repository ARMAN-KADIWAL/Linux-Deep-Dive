# Lab 72 — Managing MySQL Databases with PhpMyAdmin

Source: Lab 72.pdf; all pages reviewed from the private course folder. Independent source-based implementation; adaptations and validation scope are recorded below.

## Files

- [install_phpmyadmin.sh](install_phpmyadmin.sh)
- [config.inc.php](config.inc.php)

## Run and verify

Run `bash install_phpmyadmin.sh` to review the installation plan. On a dedicated Ubuntu LAMP VM with console access, --apply prompts for confirmation and installs the package interactively. Review existing Apache integration, restrict access to loopback/private administrative clients, validate with apache2ctl configtest and reload only after reviewing configuration. The PHP fragment is for merging into the actual server entry, not a complete replacement; cookie authentication is enabled and root/no-password access prohibited. Use an authorized limited MySQL account with privileges only on a dedicated lab schema. Access through an SSH tunnel or trusted private HTTPS endpoint and practice create table, insert/select/update/delete in that schema; remove lab data afterward. Three plan/refusal/input cases passed; php -l passed separately. Installation, Apache integration and real phpMyAdmin login/CRUD pending.

## Validation

3/3 scoped local checks passed. Applicable script syntax checked. Original course VM execution not verified.
