import pandas as pd
from sklearn.ensemble import IsolationForest

data = pd.read_csv('system_metrics.csv')
x = data[['CPU_Usage']]
model = IsolationForest(contamination=.05, random_state=42)
data['Anomaly'] = (model.fit_predict(x) == -1).astype(int)
data.to_csv('anomaly_results.csv', index=False)
print('Flagged samples:', data.Anomaly.sum())
