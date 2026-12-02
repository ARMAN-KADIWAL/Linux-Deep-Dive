# Lab 40 — Managing Partitions

Source: Lab 40.pdf; all pages reviewed from the private course folder. Independent source-based code with documented adaptations.

## Files

- [manage_partition.sh](manage_partition.sh)

## Run and verify

Run `bash manage_partition.sh` for a plan. On an explicitly authorized disposable VM with parted, fdisk, util-linux and e2fsprogs, use `sudo bash manage_partition.sh --apply`. The adapted script creates its own 128 MiB image and uses a loop partition, not a hardcoded real disk. It checks the partition parent, formats and mounts only the new partition, verifies a fixture, unmounts and detaches during cleanup. Separately practice interactive fdisk and parted resizepart/delete only against a new disposable image with no mounted filesystem; resizing a partition does not resize its filesystem. Do not shrink a filesystem by resizing its partition first. Three local tests cover plan, invalid mode and safe missing-tool refusal. Real partition creation, filesystem formatting, resize, mount and cleanup of an active loop device are untested.

## Verification

3/3 scoped local execution checks passed; Bash syntax passed. Original course VM execution not verified.
