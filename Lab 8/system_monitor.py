import argparse
import json
import time
from datetime import datetime, timezone
import psutil


class SystemMonitor:
    def __init__(self):
        self.metrics_history = []

    def collect_metrics(self):
        memory = psutil.virtual_memory()
        disk = psutil.disk_usage('/')
        io = psutil.disk_io_counters()
        net = psutil.net_io_counters()
        freq = psutil.cpu_freq()
        load = psutil.getloadavg()
        return dict(timestamp=datetime.now(timezone.utc).isoformat(),
                    cpu_percent=psutil.cpu_percent(interval=.1), cpu_count=psutil.cpu_count(),
                    cpu_freq_current=freq.current if freq else 0,
                    memory_percent=memory.percent, memory_available=memory.available,
                    memory_used=memory.used, swap_percent=psutil.swap_memory().percent,
                    disk_percent=disk.percent, disk_free=disk.free,
                    disk_read_bytes=io.read_bytes if io else 0,
                    disk_write_bytes=io.write_bytes if io else 0,
                    network_bytes_sent=net.bytes_sent if net else 0,
                    network_bytes_recv=net.bytes_recv if net else 0,
                    process_count=len(psutil.pids()), load_avg_1min=load[0],
                    load_avg_5min=load[1], load_avg_15min=load[2])

    def collect_continuous_metrics(self, samples=10, interval_seconds=1):
        for i in range(samples):
            self.metrics_history.append(self.collect_metrics())
            if i + 1 < samples:
                time.sleep(interval_seconds)
        return self.metrics_history

    def save_metrics(self, filename='system_metrics.json'):
        with open(filename, 'w') as f:
            json.dump(self.metrics_history, f, indent=2)


if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--samples', type=int, default=10)
    p.add_argument('--interval', type=float, default=1)
    args = p.parse_args()
    if args.samples < 3 or args.interval < 0:
        p.error('At least three samples and a nonnegative interval are required')
    monitor = SystemMonitor()
    monitor.collect_continuous_metrics(args.samples, args.interval)
    monitor.save_metrics()
    print(f'Saved {len(monitor.metrics_history)} samples')
