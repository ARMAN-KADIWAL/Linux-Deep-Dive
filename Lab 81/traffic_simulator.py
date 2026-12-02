import numpy as np
import pandas as pd
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt

rng = np.random.default_rng(42)
t = np.arange(0, 100, 0.1)
df = pd.DataFrame({'Time': t, 'Traffic': np.sin(t) + rng.normal(0, 0.2, len(t))})
df.to_csv('network_traffic.csv', index=False)
plt.plot(df.Time, df.Traffic)
plt.xlabel('Time'); plt.ylabel('Synthetic normalized signal')
plt.title('Simulated Network Traffic')
plt.savefig('traffic_plot.png'); plt.close()
