import argparse
from collections import Counter
import requests

if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--port', type=int, default=8080)
    p.add_argument('--count', type=int, default=10)
    a = p.parse_args()
    if not (1 <= a.port <= 65535 and 1 <= a.count <= 100):
        p.error('Invalid port or count')
    results = Counter()
    for _ in range(a.count):
        r = requests.get(f'http://127.0.0.1:{a.port}/', timeout=3)
        r.raise_for_status()
        results[r.text.strip()] += 1
    print(dict(results))
