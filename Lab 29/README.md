# Lab 29 — Case Study: Implementing an Automated Linux Admin System

Source: Lab 29.pdf; all pages reviewed from the private course folder. Source-based independent implementation with documented safety and correctness adaptations.

## Files

- [linux_automation.py](linux_automation.py)
- [linux_automation.sh](linux_automation.sh)

## Run and verify

Source filename is Lab 29.pdf but printed title says Lab 30. Both Bash and optional Python versions are present. Run `bash linux_automation.sh` or `python3 linux_automation.py`, choose 1, 2, 3, 4 and inspect the printed workspace. Deliberately replaces the unsafe shared /tmp wipe, arbitrary process SIGKILL and system log writes with isolated fixtures, read-only process listing and checked backup. Termination practice is in Lab 23. Only delete the generated scratch directory after inspecting it. Four local checks: both menus, fixture deletion, byte-identical backup and EOF handling. No real server cleanup or efficiency claims.

## Verification

4/4 scoped local checks passed. Script syntax or configuration structure checked where applicable. Original course VM completion is not independently verified.
