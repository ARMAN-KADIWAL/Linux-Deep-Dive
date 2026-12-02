from pathlib import Path
import shutil
import subprocess
import tempfile


def clean_temp_files(workspace):
    (workspace / 'temp' / 'example.tmp').unlink(missing_ok=True)
    print('Sample temporary file cleaned')


def monitor_processes():
    subprocess.run(['ps', '-eo', 'pid,pcpu,pmem,comm', '--sort=-pcpu'], check=True)


def backup_logs(workspace):
    source = workspace / 'logs' / 'syslog'
    target = workspace / 'backup' / 'syslog'
    shutil.copy2(source, target)
    if source.read_bytes() != target.read_bytes():
        raise RuntimeError('Backup differs')
    print('Sample log backed up')


if __name__ == '__main__':
    workspace = Path(tempfile.mkdtemp())
    for folder in ('temp', 'logs', 'backup'):
        (workspace / folder).mkdir()
    (workspace / 'temp' / 'example.tmp').write_text('temporary fixture\n')
    (workspace / 'logs' / 'syslog').write_text('INFO lab event\n')
    print(f'Workspace: {workspace}', flush=True)
    while True:
        print('1. Clean Temp Files | 2. Monitor Processes | 3. Backup Logs | 4. Exit')
        try:
            choice = input().strip()
        except EOFError:
            break
        if choice == '1':
            clean_temp_files(workspace)
        elif choice == '2':
            monitor_processes()
        elif choice == '3':
            backup_logs(workspace)
        elif choice == '4':
            break
        else:
            print('Invalid option')
    print(f'Inspect results in {workspace}')
