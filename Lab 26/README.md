# Lab 26 — Managing User Permissions with Sudoers

Source: Lab 26.pdf; all pages reviewed from the private course folder. Source-based independent implementation with documented safety and correctness adaptations.

## Files

- [add_sudo_user.sh](add_sudo_user.sh)

## Run and verify

Run `bash add_sudo_user.sh` in a scratch directory; choose a dedicated test username and full or narrow access. The script generates a 0440 candidate and uses real `visudo -cf` rather than directly appending to /etc/sudoers. Narrow rule permits the exact apt update operation rather than granting arbitrary package installation, which can execute privileged scripts. Review `man sudoers`, existing user/group/command aliases and use `sudo -l -U testuser` in a disposable authorized VM. Only an administrator with rollback access should install a reviewed candidate using visudo and verify the complete policy; remove the lab-only entry afterward. Three local tests: valid full candidate, valid restricted candidate, rejected root username. No privileges were granted.

## Verification

3/3 scoped local checks passed. Script syntax or configuration structure checked where applicable. Original course VM completion is not independently verified.
