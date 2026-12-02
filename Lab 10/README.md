# Lab 10 — Case Study: Leveraging AI for Linux Administration

Source: Lab 10.pdf, reviewed in full from the private course folder. Independent source-based implementation; fixes and limitations are recorded below.

## Files

- [requirements.txt](requirements.txt)
- [system_monitor.py](system_monitor.py)
- [log_analyzer.py](log_analyzer.py)

## Run and validation

Install requirements in a venv, then run system_monitor.py and log_analyzer.py. Monitor ran locally with three samples. TensorFlow script uses a fixed-width bag-of-words representation instead of the source's ragged sequence input. Syntax checked only: TensorFlow is unavailable locally. Three training examples are illustrative, not a validated classifier. Benchmark and cron integration remain untested; do not claim measured downtime/time savings.

Run in the lab directory or a temporary copy. Generated outputs and secrets should not be committed.
