import numpy as np
import pandas as pd

rng = np.random.default_rng(42)
normal = np.clip(rng.normal(50, 10, 200), 0, 100)
spikes = rng.uniform(90, 100, 10)
data = rng.permutation(np.concatenate([normal, spikes]))
pd.DataFrame({'CPU_Usage': data}).to_csv('system_metrics.csv', index=False)
