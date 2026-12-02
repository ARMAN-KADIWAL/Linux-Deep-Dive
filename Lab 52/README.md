# Lab 52 — Configuring NFS File Services

Source: Lab 52.pdf; all pages reviewed from the private course folder. Independent source-based implementation with documented corrections and safety adaptations.

## Files

- [nfs_client_setup.sh](nfs_client_setup.sh)
- [nfs_server_setup.sh](nfs_server_setup.sh)

## Run and verify

On two private VMs install nfs-kernel-server on the server and nfs-common on the client. `bash nfs_server_setup.sh CLIENT_IPV4` prints a candidate export limited to one client (root_squash retained); create a dedicated /mnt/nfs_share with appropriate mapped UID/GID and restrictive permissions. Review and integrate the export into /etc/exports or a dedicated exports.d file and validate with exportfs; limit network access to the lab client. `bash nfs_client_setup.sh SERVER_IPV4` prints fstab and mount candidates. Create /mnt/client_share, review the plan and mount the authorized share; verify with findmnt and read/write as the intended user, not necessarily root. Unmount, remove only the lab export/fstab entry and restore configuration. No package install or live config changes occur in either script. Four local candidate/input checks passed; real NFS exports/mounts pending.

## Validation

4/4 scoped local checks passed; script syntax checked. Original course VM execution not verified.
