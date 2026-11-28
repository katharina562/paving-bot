#!/bin/bash
source /opt/ros/jazzy/setup.bash
export RCUTILS_LOGGING_BUFFERED_STREAM=0
S=$(date +%s.%N)
timeout 90 stdbuf -oL ros2 run demo_nodes_cpp talker 2>&1 | while read -r l; do echo "$(echo "$(date +%s.%N) - $S" | bc | cut -c1-5)s: $l"; break; done
echo "hostname: $(hostname)"; grep -v "^#" /etc/hosts | head -5; cat /etc/resolv.conf | grep -v "^#"
S=$(date +%s.%N); getent hosts $(hostname) >/dev/null; echo "resolve own hostname: $(echo "$(date +%s.%N) - $S" | bc | cut -c1-5)s"
