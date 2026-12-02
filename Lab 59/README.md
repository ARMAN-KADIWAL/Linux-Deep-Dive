# Lab 59 — Introduction to Open Source Antivirus

Source: Lab 59.pdf; all pages reviewed from the private course folder. Independent source-based implementation with documented corrections and safety adaptations.

## Files

- [daily_clamscan.sh](daily_clamscan.sh)
- [freshclam.conf](freshclam.conf)

## Run and verify

Install the supported ClamAV packages in a disposable VM and update signatures using the configured freshclam service or a manual update when the daemon is not running. Checks 24 denotes 24 checks per day, not one every 24 hours; merge the included directives into the installed config. A running daemon alone does not establish on-access protection. Run `bash daily_clamscan.sh LAB_DIR NEW_LOG [AUTHORIZED_EMAIL]` against a harmless dedicated test directory. Each run requires a new log path. The script reports exit 0 as no reported detection, 1 as detections, and other exit codes as errors; it does not delete files. Optional mail contains a minimal alert, not the scan log. For daily cron use a unique dated log generated inside a wrapper script, confirm the exit code and review the logs. Four mocked scan/mail cases passed. Actual signature updates, antivirus scans, cron and delivery pending.

## Validation

4/4 scoped local checks passed; script syntax checked. Original course VM execution not verified.
