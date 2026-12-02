# Lab 44 — Mounting File Systems

Source: Lab 44.pdf; all pages reviewed from the private course folder. Independent source-based implementation with documented safety adaptations.

## Files

- [mount_fs.sh](mount_fs.sh)
- [unmount_fs.sh](unmount_fs.sh)

## Run and verify

Run `bash mount_fs.sh` for the plan. In a disposable VM run `sudo bash mount_fs.sh --apply` to create and mount a fresh ext4 image. Record its printed workspace, inspect df -h and the fixture. Use `bash unmount_fs.sh /tmp/linux-mount.WORKSPACE` with the actual printed workspace to preview; add --apply with sudo to unmount. Unmount checks root ownership, mountpoint and loop backing image before action. If mount or verification fails, inspect the scratch workspace and clean up only the associated loop/mount; never remove mounted data. Six plan/input/missing-tool cases passed, real mount/unmount pending.

## Validation

Bash syntax passed; 6/6 scoped local checks passed. Original course VM execution not verified.
