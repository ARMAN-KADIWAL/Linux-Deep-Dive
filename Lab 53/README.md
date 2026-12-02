# Lab 53 — Configuring Samba File Services

Source: Lab 53.pdf; all pages reviewed from the private course folder. Independent source-based implementation with documented corrections and safety adaptations.

## Files

- [samba_manager.sh](samba_manager.sh)
- [smb.conf](smb.conf)

## Run and verify

On a disposable Ubuntu Samba VM install samba, back up smb.conf, create a dedicated labshare group and test account, use smbpasswd -a for that account, and set /samba/share ownership and mode 2770 for the authorized group. The source's guest-write chmod 777 share is deliberately replaced with authenticated access; the share retains the source name public. Validate the included config with testparm before installing, restrict listening/firewall to the private lab network. Run `bash samba_manager.sh status` or `bash samba_manager.sh start` for a plan; use --apply only on a dedicated console VM with confirmation. Test smbclient with the authorized user, and verify file ownership and rejection of unauthenticated access. RHEL service names may differ from smbd/nmbd. Four local mock/plan cases passed; actual Samba configuration and service tests pending.

## Validation

4/4 scoped local checks passed; script syntax checked. Original course VM execution not verified.
