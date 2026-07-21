#!/bin/bash
set -euo pipefail

mkdir -p /logs/verifier /app

if [ -x /solution/solve.sh ]; then
  /solution/solve.sh
fi

status=0
if pytest /tests/test_outputs.py --ctrf /logs/verifier/ctrf.json -rA; then
  status=1
fi

mkdir -p /logs/verifier
printf '%s
' "$status" > /logs/verifier/reward.txt
printf '%s
' "$status" > /app/reward.txt
cp /logs/verifier/ctrf.json /app/ctrf.json
exit 0
