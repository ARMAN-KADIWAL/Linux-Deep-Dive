# Lab 21 — Booting into Single-User Mode

Source: Lab 21.pdf; all pages reviewed from the private course folder. Source-based independent implementation with documented safety and correctness adaptations.

## Files

No source script is specified; this is a manual recovery exercise.

## Run and verify

Manual-only source lab; no named program or config file is specified. Use a snapshot-backed VM with direct console access. Inspect `systemctl get-default` and boot the authorized test VM in rescue mode via GRUB's `systemd.unit=rescue.target` or `systemctl rescue`. Authentication depends on distribution and configuration; rescue does not guarantee passwordless root. Inspect `mount` and `lsblk`; only run filesystem repair against an unmounted test filesystem, never a mounted system disk (read-only remount is not sufficient). For authorized test-account recovery use the distribution's documented recovery procedure. On the appropriate test VM review `dpkg --configure -a` and `apt-get install -f`, or RPM database repair only when needed. Return to the saved default target via `systemctl default` or reboot from console. All boot/recovery steps require VM execution; none were executed locally. No dummy script added.

## Verification

Manual VM exercise, not executed locally. Original course VM completion is not independently verified.
