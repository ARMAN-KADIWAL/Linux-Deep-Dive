# Lab 27 — Automating System Performance Optimization

Source: Lab 27.pdf; all pages reviewed from the private course folder. Source-based independent implementation with documented safety and correctness adaptations.

## Files

- [monitor.py](monitor.py)
- [optimize.py](optimize.py)
- [optimize.service](optimize.service)
- [requirements.txt](requirements.txt)

## Run and verify

Create a venv and install requirements.txt. Run `python3 monitor.py --samples 10`, then `python3 optimize.py` for read-only recommendations. IsolationForest fits the sampled metrics, not a validated production predictor. To test priority adjustment, start your own disposable sleep process and use `python3 optimize.py --apply-pid PID`, then explicitly confirm. The optional optimize.service retains the systemd exercise but is a read-only oneshot service with restricted permissions; review its paths before installing in a disposable VM. Glances and service deployment were not tested. Five local checks: real metrics/anomaly model, invalid count, read-only optimizer, actual child nice=19, cancellation.

## Verification

5/5 scoped local checks passed. Script syntax or configuration structure checked where applicable. Original course VM completion is not independently verified.
