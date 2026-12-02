import pandas as pd
from pyod.models.knn import KNN
from sklearn.preprocessing import StandardScaler
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt

if __name__ == '__main__':
    df = pd.read_csv('system_logs.csv')
    df['log_level_num'] = df.log_level.map({'INFO': 0, 'WARNING': 1, 'ERROR': 2})
    if df.log_level_num.isna().any() or len(df) < 3:
        raise ValueError('Need at least three rows with known severity')
    features = StandardScaler().fit_transform(df[['log_level_num', 'count']])
    model = KNN(n_neighbors=min(2, len(df)-1), contamination=.34)
    df['anomaly'] = model.fit_predict(features)
    plt.scatter(df['count'], df.log_level_num, c=df.anomaly)
    plt.xlabel('Count'); plt.ylabel('Severity')
    plt.savefig('log_anomalies.png'); plt.close()
    print(df.to_string(index=False))
