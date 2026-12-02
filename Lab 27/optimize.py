import argparse
import os
import time
import psutil


def adjust_priority(pid, priority=19):
    proc = psutil.Process(pid)
    if pid in (1, os.getpid(), os.getppid()) or proc.uids().effective != os.geteuid():
        raise PermissionError('Select an owned test process')
    proc.nice(priority)
    return proc.nice()


def recommendations():
    processes = list(psutil.process_iter(['pid', 'name', 'cpu_percent']))
    time.sleep(0.2)
    for proc in processes:
        try:
            cpu = proc.cpu_percent()
            if cpu > 80 and proc.uids().effective == os.geteuid():
                print(f'Review PID {proc.pid}: {cpu:.1f}% CPU; proposed nice=19')
        except (psutil.NoSuchProcess, psutil.AccessDenied):
            continue


if __name__ == '__main__':
    p = argparse.ArgumentParser(description='Read-only recommendations by default')
    p.add_argument('--apply-pid', type=int)
    args = p.parse_args()
    if args.apply_pid is None:
        recommendations()
    else:
        if input('Confirm owned test process (yes): ') != 'yes':
            raise SystemExit(1)
        print('New nice value:', adjust_priority(args.apply_pid))
