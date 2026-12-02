#!/bin/bash
set -euo pipefail
mkdir -p lab_files
cd lab_files
touch file1.txt file2.txt file3.txt
printf 'Files created successfully!\n'
