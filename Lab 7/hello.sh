#!/bin/bash
set -euo pipefail
case ${1:-hello} in
  hello) echo 'Hello, World!' ;;
  variables) greeting='Welcome to Bash Scripting'; echo "$greeting" ;;
  admin) echo 'Welcome, Administrator!' ;;
  loop) for i in {1..5}; do echo "Iteration $i"; done ;;
  *) echo 'Access Denied' ;;
esac
