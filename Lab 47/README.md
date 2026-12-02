# Lab 47 — Configuring Logical Volume Manager (LVM)

Source: Lab 47.pdf; all pages reviewed from the private course folder. Independent source-based implementation with documented safety adaptations.

## Files

- [lvm_setup.sh](lvm_setup.sh)

## Run and verify

Run `bash lvm_setup.sh` for the plan. In a disposable VM install lvm2 and e2fsprogs, ensure loop/device mapper support, then use `sudo bash lvm_setup.sh --apply`. The script builds PV/VG/LV on a new 512 MiB image with a unique VG and 128 MiB LV (scaled down from the source 10 GiB example), formats and mounts the LV, verifies a fixture, and removes its lab VG/PV/loop on success. If a command fails, use printed workspace/PV/VG identifiers to inspect resources; unmount the lab target first, remove only the lab VG and PV, and detach its loop before deleting the scratch image. No forced PV initialization. Plan, invalid mode and missing-tool refusal tested; actual LVM workflow and failure cleanup pending.

## Validation

Bash syntax passed; 3/3 scoped local checks passed. Original course VM execution not verified.
