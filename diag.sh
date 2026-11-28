#!/bin/bash
source ~/hackathon/ros_env.sh
pgrep -fa "[r]obot_state_publisher|[r]os2_control_node" | cut -c1-90
grep -iE "error|exception|died" /tmp/bringup_real.log | head -5
echo "--- nodes:"; timeout 20 ros2 node list --no-daemon 2>&1
echo "--- description topic info:"; timeout 20 ros2 topic info /dsr01/robot_description --no-daemon -v 2>&1 | grep -E "Publisher count|Subscription count|Reliability|Durability|Node name" 
echo "--- description size:"; timeout 20 ros2 topic echo --once /dsr01/robot_description --qos-durability transient_local --qos-reliability reliable 2>&1 | wc -c
