import pandas as pd
from sklearn.ensemble import IsolationForest

# Synthetic per-window counts, not actual incident evidence.
logs = pd.DataFrame({'failed_logins': [0, 1, 0, 2, 1, 0, 1, 2, 0, 1, 35, 0]})
model = IsolationForest(contamination=0.1, random_state=42)
logs['anomaly'] = model.fit_predict(logs[['failed_logins']])
print(logs[logs.anomaly == -1].to_string(index=False))
