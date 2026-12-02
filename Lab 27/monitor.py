import argparse
import pandas as pd
import psutil
from sklearn.ensemble import IsolationForest


def collect_metrics():
    return dict(cpu_percent=psutil.cpu_percent(interval=0.1),
                memory_percent=psutil.virtual_memory().percent,
                disk_usage=psutil.disk_usage('/').percent)


def analyze(samples):
    df = pd.DataFrame([collect_metrics() for _ in range(samples)])
    model = IsolationForest(contamination=0.1, random_state=42)
    df['anomaly'] = model.fit_predict(df)
    return df


if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--samples', type=int, default=100)
    args = p.parse_args()
    if args.samples < 3:
        p.error('At least three samples required')
    df = analyze(args.samples)
    print(df.describe())
    print(df[df.anomaly == -1])
