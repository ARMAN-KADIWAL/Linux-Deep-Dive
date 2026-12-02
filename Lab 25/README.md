# Lab 25 — Copying Files Between Systems

Source: Lab 25.pdf; all pages reviewed from the private course folder. Source-based independent implementation with documented safety and correctness adaptations.

## Files

- [archive_transfer.sh](archive_transfer.sh)
- [transfer_script.sh](transfer_script.sh)

## Run and verify

Two authorized private VMs are required. Verify the host key independently, set up a dedicated SSH key (source uses RSA 4096), install only its public key and confirm login. Use scp and rsync on disposable files. Run `bash transfer_script.sh user host ./testdir /home/user/lab` and inspect file_transfer.log; remote directory must exist. The added archive_transfer.sh implements the source's final compression-and-checksum task: same four arguments, verify the returned SHA-256. Keep host-key checking on; do not commit keys or logs. Four local tests: real local rsync through mocked SSH dispatch, archive checksum success with mock transports, checksum mismatch rejection, invalid destination. Actual SSH/SCP connection, key setup and cron not tested.

## Verification

4/4 scoped local checks passed. Script syntax or configuration structure checked where applicable. Original course VM completion is not independently verified.
