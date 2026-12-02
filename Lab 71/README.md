# Lab 71 — Installing MySQL Server

Source: Lab 71.pdf; all pages reviewed from the private course folder. Independent source-based implementation; adaptations and validation scope are recorded below.

## Files

- [mysql_auto_install.sh](mysql_auto_install.sh)

## Run and verify

Run `bash mysql_auto_install.sh` or pass ubuntu, debian or rhel to review the distribution-specific installation plan. On an authorized disposable VM review package availability and select MySQL rather than assuming Debian's default database is Oracle MySQL. Install the chosen package, enable the appropriate service, inspect mysql --version and systemctl status. Run mysql_secure_installation interactively as appropriate for the installed server, without hardcoding a password or assuming a particular authentication plugin. Check SELECT 1 through authorized local administrative access; verify anonymous accounts, test database and remote administrative access according to the installed version. Create a least-privilege application user, restrict the listener to local/private access and inspect grants. The included script generates a plan only. Four distro/negative-input checks passed; actual database installation, service, security configuration and queries pending.

## Validation

4/4 scoped local checks passed. Applicable script syntax checked. Original course VM execution not verified.
