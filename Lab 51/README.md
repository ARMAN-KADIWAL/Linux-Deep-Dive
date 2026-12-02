# Lab 51 — Passwordless SSH Authentication

Source: Lab 51.pdf; all pages reviewed from the private course folder. Independent source-based implementation with documented corrections and safety adaptations.

## Files

- [deploy_ssh_keys.sh](deploy_ssh_keys.sh)
- [server_list.txt](server_list.txt)

## Run and verify

On two authorized private VMs, ensure SSH server is running and independently verify host keys. Generate a dedicated RSA 4096-bit key with `ssh-keygen -t rsa -b 4096 -f ~/.ssh/lab51_rsa` and a passphrase; use ssh-agent if needed. Do not overwrite existing keys. Edit server_list.txt to list only authorized hosts; examples are commented out. Run `bash deploy_ssh_keys.sh USER ~/.ssh/lab51_rsa.pub server_list.txt` for the plan; append `--apply` for explicitly approved deployment. ssh-copy-id may require interactive authentication. The script uses a separate file descriptor for the host list and strict host-key verification, and checks key-based login with BatchMode. Remove the dedicated public key from authorized_keys after the exercise. Four mock/plan checks passed; no actual SSH key generation, remote login or deployment tested.

## Validation

4/4 scoped local checks passed; script syntax checked. Original course VM execution not verified.
