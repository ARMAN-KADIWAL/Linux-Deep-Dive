# Lab 5 — Managing Log Files in Linux

Source: Lab 5.pdf, reviewed in full from the private course folder. Independent source-based implementation; fixes and limitations are recorded below.

## Files

- [log_analyzer.sh](log_analyzer.sh)
- [myapp.conf](myapp.conf)

## Run and validation

Run `bash log_analyzer.sh /path/to/readable.log`. A scratch log was tested locally; missing keyword matches are valid. `myapp.conf` is the source-style logrotate policy; its path/ownership were redirected to temporary fixtures for a successful compressed rotation test. Do not force rotation of real logs without authorization. Install the policy only in a dedicated VM and inspect `logrotate -d` first.

Run in the lab directory or a temporary copy. Generated outputs and secrets should not be committed.
