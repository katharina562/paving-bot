#!/bin/bash
setsid ~/hackathon/start_real.sh < /dev/null > /tmp/start_out.txt 2>&1 &
for i in $(seq 1 100); do grep -qE "READY|FAILED" /tmp/start_out.txt && break; sleep 1; done
cat /tmp/start_out.txt
echo "waiting-for-description lines: $(grep -c 'Waiting for data' /tmp/bringup_real.log)"
