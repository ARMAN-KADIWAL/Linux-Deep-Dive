import argparse
import psutil
import pandas as pd
from sklearn.ensemble import IsolationForest


def collect_metrics():
    return {'cpu': psutil.cpu_percent(interval=.1), 'ram': psutil.virtual_memory().percent}


def detect_anomaly(history):
    return IsolationForest(contamination=.1, random_state=42).fit_predict(pd.DataFrame(history))


if __name__ == '__main__':
    p = argparse.ArgumentParser(); p.add_argument('--samples', type=int, default=10)
    args = p.parse_args()
    if args.samples < 3:
        p.error('At least 3 samples required')
    history = [collect_metrics() for _ in range(args.samples)]
    print(pd.DataFrame(history)); print('Anomalies detected:', detect_anomaly(history))
