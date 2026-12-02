import argparse
import joblib
import pandas as pd
import psutil

if __name__ == '__main__':
    parser = argparse.ArgumentParser(description='Review-only service prediction')
    parser.add_argument('--cpu', type=float)
    parser.add_argument('--memory', type=float)
    args = parser.parse_args()
    cpu = psutil.cpu_percent(interval=.1) if args.cpu is None else args.cpu
    mem = psutil.virtual_memory().percent if args.memory is None else args.memory
    if not (0 <= cpu <= 100 and 0 <= mem <= 100):
        parser.error('Metrics must be between 0 and 100')
    # Only load a trusted artifact generated locally by train_model.py.
    model = joblib.load('service_predictor.joblib')
    sample = pd.DataFrame([[cpu, mem]], columns=['cpu_usage', 'memory_usage'])
    prediction = int(model.predict(sample)[0])
    action = 'start' if prediction else 'stop'
    print(f'Illustrative recommendation: {action} apache2; applied=False')
