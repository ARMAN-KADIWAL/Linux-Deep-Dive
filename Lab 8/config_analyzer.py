import json
from pathlib import Path
import numpy as np
import pandas as pd
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from sklearn.ensemble import IsolationForest
from sklearn.cluster import KMeans
from sklearn.preprocessing import StandardScaler


class AIConfigAnalyzer:
    features = ['cpu_percent', 'memory_percent', 'disk_percent', 'load_avg_1min', 'process_count']

    def load_metrics(self, filename='system_metrics.json'):
        if Path(filename).is_file():
            return pd.read_json(filename), 'collected'
        rng = np.random.default_rng(42)
        cpu = np.repeat([20, 70, 5], [30, 30, 40])
        mem = np.repeat([40, 80, 20], [30, 30, 40])
        df = pd.DataFrame({'cpu_percent': np.clip(cpu + rng.normal(0, 8, 100), 0, 100),
                           'memory_percent': np.clip(mem + rng.normal(0, 10, 100), 0, 100),
                           'disk_percent': rng.uniform(25, 35, 100),
                           'load_avg_1min': np.maximum(0, cpu / 25 + rng.normal(0, .5, 100)),
                           'process_count': rng.integers(80, 120, 100)})
        return df, 'synthetic'

    def analyze_patterns(self, df, source):
        if len(df) < 3:
            raise ValueError('At least 3 samples required')
        scaled = StandardScaler().fit_transform(df[self.features])
        df['anomaly'] = IsolationForest(contamination=.1, random_state=42).fit_predict(scaled)
        df['cluster'] = KMeans(n_clusters=3, n_init=10, random_state=42).fit_predict(scaled)
        cpu, mem = float(df.cpu_percent.mean()), float(df.memory_percent.mean())
        count = int((df.anomaly == -1).sum())
        recommendations = []
        if cpu > 80 or cpu < 20:
            recommendations.append({'category': 'CPU', 'recommendation': 'Review CPU capacity and governor'})
        if mem > 85 or mem < 30:
            recommendations.append({'category': 'Memory', 'recommendation': 'Review memory sizing and swap'})
        if count:
            recommendations.append({'category': 'Anomaly', 'recommendation': 'Review anomalous samples and logs'})
        clusters = {str(k): int(v) for k, v in df.cluster.value_counts().items()}
        return dict(source=source, summary=dict(total_samples=len(df), avg_cpu=cpu, avg_memory=mem,
                    anomaly_count=count), clusters=clusters, recommendations=recommendations)

    def visualize_analysis(self, df):
        fig, ax = plt.subplots(2, 2, figsize=(10, 8))
        df[['cpu_percent', 'memory_percent']].plot(ax=ax[0, 0])
        ax[0, 1].scatter(df.cpu_percent, df.memory_percent, c=df.anomaly)
        ax[0, 1].set_title('Anomaly labels')
        ax[1, 0].scatter(df.cpu_percent, df.memory_percent, c=df.cluster)
        ax[1, 0].set_title('Clusters')
        df[['cpu_percent', 'memory_percent']].plot.hist(ax=ax[1, 1], alpha=.5)
        fig.tight_layout()
        fig.savefig('system_analysis.png')
        plt.close(fig)


if __name__ == '__main__':
    analyzer = AIConfigAnalyzer()
    df, source = analyzer.load_metrics()
    insights = analyzer.analyze_patterns(df, source)
    analyzer.visualize_analysis(df)
    Path('ai_insights.json').write_text(json.dumps(insights, indent=2))
    print(json.dumps(insights, indent=2))
