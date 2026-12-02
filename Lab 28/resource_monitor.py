import argparse
import time
import psutil


def get_system_resources():
    return {'CPU Usage (%)': psutil.cpu_percent(interval=0.1),
            'Memory Usage (%)': psutil.virtual_memory().percent,
            'Disk Usage (%)': psutil.disk_usage('/').percent}


def check_alerts(resources):
    return [f'High {name.split()[0]} usage!' for name, value in resources.items() if value > 80]


if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--samples', type=int, default=0, help='0 means continuous')
    p.add_argument('--interval', type=float, default=5)
    args = p.parse_args()
    if args.samples < 0 or args.interval < 0:
        p.error('Nonnegative values required')
    count = 0
    try:
        while args.samples == 0 or count < args.samples:
            resources = get_system_resources()
            print('Resource Dashboard')
            for key, value in resources.items():
                print(f'{key}: {value}')
            for alert in check_alerts(resources):
                print(alert)
            count += 1
            if args.samples == 0 or count < args.samples:
                time.sleep(args.interval)
    except KeyboardInterrupt:
        pass
