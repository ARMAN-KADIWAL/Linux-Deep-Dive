import pandas as pd

logs = ['2023-01-01 10:00:00 ERROR Disk space low on /dev/sda1',
        '2023-01-01 10:05:00 WARNING CPU usage exceeded 90%',
        '2023-01-01 10:10:00 INFO Backup completed successfully']
if __name__ == '__main__':
    print(pd.DataFrame([log.split(' ', 3) for log in logs],
                       columns=['Date', 'Time', 'Level', 'Message']).to_string(index=False))
