#!/bin/bash
# Start bringup, watch it for 60 s, report. No motion.
source ~/hackathon/ros_env.sh
LOG=/tmp/bringup_watch.log
ros2 launch dsr_bringup2 dsr_bringup2_rviz.launch.py mode:=real host:=192.168.137.100 port:=12345 model:=m1013 gui:=false > $LOG 2>&1 &
for t in 10 20 30 45 60; do
  sleep $(( t - ${last:-0} )); last=$t
  st=$(timeout 8 ros2 service call /dsr01/system/get_robot_state dsr_msgs2/srv/GetRobotState 2>&1 | grep -o "robot_state=[0-9]*")
  echo "t=${t}s ${st:-no answer} | control_node: $(pgrep -f '[r]os2_control_node' >/dev/null && echo alive || echo DEAD)"
done
echo "--- key log lines:"
grep -E "\[RT\]|RT control|Unable|heartbeat|Failed|ERROR|died|AUTHORITY|ROBOT_STATE|servo|SERVO|LOSS|DENY|disconnect|CLOSED" $LOG | grep -v "FIFO RT" | cut -c1-200 | head -30
pkill -INT -f "[d]sr_bringup2_rviz"; sleep 3; pkill -9 -f "[r]os2_control_node|[d]sr_bringup2|[r]obot_state_pub|[s]pawner"
