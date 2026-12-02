#!/usr/bin/env python3
import re
import subprocess
import sys

if len(sys.argv) != 2 or not re.fullmatch(r'lab-[a-zA-Z0-9][a-zA-Z0-9_.-]{0,63}', sys.argv[1]):
    print('UNKNOWN: supply a dedicated lab container name'); sys.exit(3)
try:
    result = subprocess.run(['docker', 'inspect', '--type', 'container', '--format', '{{.State.Running}}', '--', sys.argv[1]], capture_output=True, text=True, timeout=5, check=True)
except (OSError, subprocess.SubprocessError):
    print('UNKNOWN: Docker inspection failed'); sys.exit(3)
state = result.stdout.strip()
if state == 'true':
    print('OK: lab container running'); sys.exit(0)
if state == 'false':
    print('CRITICAL: lab container stopped'); sys.exit(2)
print('UNKNOWN: unexpected Docker state'); sys.exit(3)
