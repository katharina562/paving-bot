#!/bin/bash
source /opt/ros/jazzy/setup.bash
export RCUTILS_LOGGING_BUFFERED_STREAM=0 ROS_DOMAIN_ID=78 FASTRTPS_DEFAULT_PROFILES_FILE=/home/administrator/hackathon/fastdds_lo_udponly.xml
timeout 45 ros2 run demo_nodes_cpp talker >/dev/null 2>&1 &
S=$(date +%s)
timeout 40 stdbuf -oL ros2 run demo_nodes_cpp listener 2>&1 | while read -r l; do echo "first msg after $(( $(date +%s) - S ))s: $l"; break; done
pkill -f "demo_nodes_cpp/[t]alker"
grep ^hosts /etc/nsswitch.conf
