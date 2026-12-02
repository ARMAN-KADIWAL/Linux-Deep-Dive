# Lab 4 — Working with Text Files

Source: Lab 4.pdf, reviewed in full from the private course folder. Independent source-based implementation; fixes and limitations are recorded below.

## Files

- [sample.txt](sample.txt)
- [system.log](system.log)
- [log_parser.sh](log_parser.sh)

## Run and validation

Run `cat sample.txt`, `grep Error sample.txt`, `awk '{print $2}' sample.txt`, `sed 's/Error/Critical/' sample.txt` and `bash log_parser.sh`. The correct second column of the Warning line is Low, not disk. Use `awk '{print $1,$2,$3}' system.log` for timestamp plus level; use `sed 's/ERROR/CRITICAL/' system.log > system_updated.log` for the generated file. Local parser filtering passed. Data files are sample fixtures, not system logs.

Run in the lab directory or a temporary copy. Generated outputs and secrets should not be committed.
