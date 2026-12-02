# Lab 28 — Creating a Resource Management Dashboard

Source: Lab 28.pdf; all pages reviewed from the private course folder. Source-based independent implementation with documented safety and correctness adaptations.

## Files

- [requirements.txt](requirements.txt)
- [resource_monitor.py](resource_monitor.py)

## Run and verify

Source filename is Lab 28.pdf but its printed title says Lab 29. Keep filename-based numbering to avoid collision. Install requirements.txt in a venv. Run `python3 resource_monitor.py --samples 2 --interval 0` for a finite dashboard, or omit arguments for continuous output (Ctrl+C stops it). Compare top/free/df; threshold remains strictly greater than 80%. Two local checks: live dashboard and synthetic alert boundaries. No stress-ng load generated.

## Verification

2/2 scoped local checks passed. Script syntax or configuration structure checked where applicable. Original course VM completion is not independently verified.
