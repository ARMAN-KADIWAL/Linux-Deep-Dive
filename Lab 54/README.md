# Lab 54 — Scheduling Tasks with Cron

Source: Lab 54.pdf; all pages reviewed from the private course folder. Independent source-based implementation with documented corrections and safety adaptations.

## Files

- [cleanup_logs.sh](cleanup_logs.sh)
- [daily_backup.sh](daily_backup.sh)
- [test_cron.sh](test_cron.sh)

## Run and verify

Create `$HOME/linux-lab54/important_files` and `$HOME/linux-lab54/logs` for disposable fixtures. Run `bash test_cron.sh`, `bash daily_backup.sh`, and `bash cleanup_logs.sh` (preview), then `bash cleanup_logs.sh --apply` only after reviewing the dedicated lab logs. Backup uses unique archive names, verifies the archive and rejects nesting the backup inside the source. Cleanup never targets /var/log. In the VM use crontab -l and crontab -e; schedule the absolute paths of test_cron.sh every minute, daily_backup.sh at `0 2 * * *`, and reviewed lab-only cleanup at `0 3 * * *`. Use an explicit shell and writable paths, confirm logs/archives, remove the test jobs afterward. Five real local cases passed including restored archive content and deletion of only the old scratch log. Actual cron daemon scheduling not tested.

## Validation

5/5 scoped local checks passed; script syntax checked. Original course VM execution not verified.
