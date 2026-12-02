#!/usr/bin/env python3
import sys
import numpy as np
import pandas as pd
from sklearn.ensemble import IsolationForest

try:
    if len(sys.argv) != 2:
        raise ValueError('Provide a metrics CSV')
    data = pd.read_csv(sys.argv[1])['CPU_Usage'].to_numpy(dtype=float)
    if len(data) < 51 or not np.isfinite(data).all() or np.any((data < 0) | (data > 100)):
        raise ValueError('Need 51 or more finite CPU percentages')
    history, latest = data[-51:-1].reshape(-1, 1), data[-1]
    model = IsolationForest(contamination=.05, random_state=42).fit(history)
    anomaly = model.predict([[latest]])[0] == -1
except Exception as exc:
    print(f'UNKNOWN: {type(exc).__name__}: {exc}'); sys.exit(3)
print(f'{"CRITICAL: anomaly" if anomaly else "OK: no anomaly"} | cpu={latest:.2f}%;')
sys.exit(2 if anomaly else 0)
