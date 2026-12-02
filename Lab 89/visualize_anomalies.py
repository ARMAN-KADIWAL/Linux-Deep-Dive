import pandas as pd
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt

results = pd.read_csv('anomaly_results.csv')
for flag, label, color in [(0, 'Normal', 'blue'), (1, 'Anomaly', 'red')]:
    group = results[results.Anomaly == flag]
    plt.scatter(group.index, group.CPU_Usage, label=label, color=color)
plt.xlabel('Sample'); plt.ylabel('CPU usage (%)'); plt.legend()
plt.savefig('anomaly_plot.png'); plt.close()
