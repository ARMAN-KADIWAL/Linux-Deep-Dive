import pickle
import numpy as np
import pandas as pd
from sklearn.ensemble import RandomForestRegressor
from sklearn.metrics import mean_absolute_error

# Phase features are specific to the known synthetic sine generator.
def features(t):
    return np.column_stack([np.sin(t), np.cos(t)])

if __name__ == '__main__':
    df = pd.read_csv('network_traffic.csv').sort_values('Time')
    cut = int(len(df) * 0.8)
    x, y = features(df.Time), df.Traffic.to_numpy()
    model = RandomForestRegressor(n_estimators=100, random_state=42).fit(x[:cut], y[:cut])
    print(f'Synthetic chronological holdout MAE: {mean_absolute_error(y[cut:], model.predict(x[cut:])):.3f}')
    with open('traffic_model.pkl', 'wb') as f:
        pickle.dump(model, f)
