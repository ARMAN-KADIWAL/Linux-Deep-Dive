# Lab 89 — AI-Powered Predictive Monitoring and Anomaly Detection

Source: Lab 89.pdf; all pages reviewed from the private course folder. Independent source-based implementation; adaptations and validation scope are recorded below.

## Files

- [generate_data.py](generate_data.py)
- [anomaly_detection.py](anomaly_detection.py)
- [visualize_anomalies.py](visualize_anomalies.py)
- [check_anomaly.py](check_anomaly.py)
- [requirements.txt](requirements.txt)
- [commands.cfg](commands.cfg)
- [localhost.cfg](localhost.cfg)

## Run and verify

In a virtual environment install requirements.txt. Run `python generate_data.py`, `python anomaly_detection.py`, and `python visualize_anomalies.py`; inspect system_metrics.csv, anomaly_results.csv and anomaly_plot.png. Offline training flags synthetic outliers; it is not validated production detection. `python check_anomaly.py system_metrics.csv` trains on the previous 50 samples, excluding the latest, and emits Nagios status 0 (OK), 2 (CRITICAL) or 3 (UNKNOWN). It rejects missing or invalid metrics. For real monitoring provide a fresh authorized time-ordered data source, validate thresholds against normal and anomalous history, install a dedicated venv/plugin and merge commands.cfg/localhost.cfg with correct paths. Validate Nagios config before reloading. Six local checks passed: CSV generation, model result, plot, normal fixture, anomalous fixture and missing input. No live monitoring integration. PyOD is optional and not used by the IsolationForest implementation.

## Validation

6/6 scoped local cases passed; applicable Bash/Python syntax checked. Original course VM execution not verified.
