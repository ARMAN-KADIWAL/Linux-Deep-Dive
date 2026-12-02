# Lab 48 — Overview of Linux Services

Source: Lab 48.pdf; all pages reviewed from the private course folder. Independent source-based implementation with documented safety adaptations.

## Files

- [list_services.sh](list_services.sh)
- [manage_service.sh](manage_service.sh)

## Run and verify

Use `bash list_services.sh` on a systemd VM; compare `ps -p 1 -o comm=`, systemctl list-units and service --status-all on supported systems. `bash manage_service.sh sshd stop` prints the original type of action as a plan; actual apply is limited to administrator-created dedicated lab-*.service units. For example, create a harmless test unit on the VM, validate it, then run `bash manage_service.sh lab-demo.service start --apply` and later stop it. Inspect journalctl and verify enable/start distinctions; remove the test unit. Five mock dispatch/input tests passed; no live service transition verified.

## Validation

Bash syntax passed; 5/5 scoped local checks passed. Original course VM execution not verified.
