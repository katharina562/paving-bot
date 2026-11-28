#!/bin/bash
# Connect ROS 2 to the real Doosan M1013 (no motion). Stop with: ~/hackathon/stop_real.sh
source ~/hackathon/ros_env.sh
nohup ros2 launch dsr_bringup2 dsr_bringup2_rviz.launch.py mode:=real host:=192.168.137.100 port:=12345 model:=m1013 gui:=false > /tmp/bringup_real.log 2>&1 &
for i in $(seq 1 90); do
  if grep -q "Connecting failure" /tmp/bringup_real.log; then echo "CONNECT FAILED - stopping"; ~/hackathon/stop_real.sh; exit 1; fi
  if grep -q "Configured and activated dsr_controller2" /tmp/bringup_real.log; then echo "READY after ${i}s"; break; fi
  sleep 1
done
grep -E "AUTHORITY|DRCF version|RT control|ERROR" /tmp/bringup_real.log | head
