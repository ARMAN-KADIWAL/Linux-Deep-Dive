# Lab 50 — Configuring SSH for Remote Access

Source: Lab 50.pdf; all pages reviewed from the private course folder. Independent source-based implementation with documented safety adaptations.

## Files

- [ssh_setup.sh](ssh_setup.sh)
- [sshd_config](sshd_config)

## Run and verify

Run `bash ssh_setup.sh 2222 192.0.2.0/24 > candidate.conf` to generate the SSH snippet and review the scoped UFW rule on stderr. Replace the documentation subnet with the actual private authorized client subnet. The script does not install packages, edit /etc/ssh, enable a firewall or restart SSH. In a private console-access VM install openssh-server, set up and verify key login before disabling passwords, back up existing configuration, integrate the reviewed snippet while checking include ordering and effective sshd -T settings, validate with sshd -t, preserve existing management access and review firewall rules before reload. Debian/Ubuntu commonly use ssh.service, RHEL sshd.service; socket activation may also affect port selection. Test a normal key login and rejected root login from the private peer before removing old access. Four candidate generation and input cases passed. Actual sshd config validation and remote authentication pending.

## Validation

Bash syntax passed; 4/4 scoped local checks passed. Original course VM execution not verified.
