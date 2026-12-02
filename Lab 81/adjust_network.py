import argparse
import pickle
import time
from train_model import features

p = argparse.ArgumentParser(description='Simulated recommendations only')
p.add_argument('--samples', type=int, default=3)
p.add_argument('--interval', type=float, default=5)
a = p.parse_args()
if not 1 <= a.samples <= 100 or not 0 <= a.interval <= 60:
    p.error('Invalid samples or interval')
# Load only the artifact produced by the trusted local training script.
with open('traffic_model.pkl', 'rb') as f:
    model = pickle.load(f)
for i in range(a.samples):
    prediction = model.predict(features([time.time() % 100]))[0]
    action = 'review load balancing' if prediction > .8 else 'review capacity' if prediction < .2 else 'no change'
    print(f'{prediction:.3f}: {action}; applied=False')
    if i + 1 < a.samples:
        time.sleep(a.interval)
