#!/bin/bash
set -euo pipefail
printf 'File System Monitoring Report\n'; date
printf '\n1. Overall Disk Usage:\n'
df -h --output=source,fstype,size,pcent,target | awk 'NR==1 || ($2!="tmpfs" && $1 !~ /^\/dev\/loop/)' 
printf '\n2. Partitions Over 80%% Full:\n'
df -P | awk 'NR>1 && int($5)>80 {print $1 " is " $5 " full"}'
printf '\n3. Inode Usage:\n'
df -i | awk 'NR==1 || int($5)>0'
