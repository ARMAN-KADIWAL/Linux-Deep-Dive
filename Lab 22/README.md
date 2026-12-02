# Lab 22 — System Performance Reporting

Source: Lab 22.pdf; all pages reviewed from the private course folder. Source-based independent implementation with documented safety and correctness adaptations.

## Files

- [performance_report.sh](performance_report.sh)

## Run and verify

Use `bash performance_report.sh 6 5` to collect six samples at five-second intervals. The optional third argument specifies the output path. Inspect CSV; CPU is measured from /proc/stat deltas, memory uses available memory, disk uses the root mount and load averages have three separate fields. Explore top/htop, `vmstat 1 5` and `sar -u`/`sar -r` in a suitable VM. Configure hourly cron with an absolute script and output path only after review; cron and sysstat service were not tested. Two local checks passed: valid CSV schema and metrics, invalid sample count.

## Verification

2/2 scoped local checks passed. Script syntax or configuration structure checked where applicable. Original course VM completion is not independently verified.
