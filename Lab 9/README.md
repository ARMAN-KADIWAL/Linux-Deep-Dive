# Lab 9 — AI for Log Analysis

Source: Lab 9.pdf, reviewed in full from the private course folder. Independent source-based implementation; fixes and limitations are recorded below.

## Files

- [requirements.txt](requirements.txt)
- [log_pipeline.py](log_pipeline.py)
- [system_logs.csv](system_logs.csv)
- [historical_logs.csv](historical_logs.csv)
- [anomaly_detection.py](anomaly_detection.py)
- [failure_prediction.py](failure_prediction.py)

## Run and validation

Install requirements in a venv. Run log_pipeline.py, anomaly_detection.py and failure_prediction.py. The latter two use local CSV files. Source three-row history was insufficient for meaningful train/test split; replaced with clearly synthetic 24-row fixture. Log parsing and Random Forest ran locally. PyOD is missing locally: anomaly_detection.py syntax checked but runtime pending. Three-point KNN results do not establish predictive quality or guarantee which point is flagged.

Run in the lab directory or a temporary copy. Generated outputs and secrets should not be committed.
