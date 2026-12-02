# Lab 24 — Checking and Changing Run Levels

Source: Lab 24.pdf; all pages reviewed from the private course folder. Source-based independent implementation with documented safety and correctness adaptations.

## Files

- [runlevel_switch.sh](runlevel_switch.sh)

## Run and verify

Run `bash runlevel_switch.sh --plan 08` or `bash runlevel_switch.sh --plan 22`. The script retains the 22:00–06:00 CLI decision logic and fixes decimal hour handling. On a snapshot-backed console VM inspect `systemctl get-default`, `runlevel` where supported, and practice `systemctl isolate`/`set-default` for multi-user or graphical targets; restore the recorded default afterward. The explicit --apply path requires console-like conditions and confirmation, but those checks cannot establish that a machine is disposable. Do not execute over SSH or install an unattended target-switching cron job. Eight local checks passed: six hour boundaries, invalid hour and noninteractive apply refusal. Real target changes not tested.

## Verification

8/8 scoped local checks passed. Script syntax or configuration structure checked where applicable. Original course VM completion is not independently verified.
