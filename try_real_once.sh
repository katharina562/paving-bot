#!/bin/bash
# One connection attempt to the real robot; aborts on first failure. No motion.
source /opt/ros/jazzy/setup.bash
source ~/ros2_ws/install/setup.bash
export ROS_AUTOMATIC_DISCOVERY_RANGE=LOCALHOST
LOG=/tmp/bringup_real.log
stop_all() { pkill -INT -f "[d]sr_bringup2_rviz"; sleep 3; pkill -9 -f "[r]os2_control_node|[d]sr_bringup2|[r]obot_state_pub|[s]pawner"; }
nohup ros2 launch dsr_bringup2 dsr_bringup2_rviz.launch.py mode:=real host:=192.168.137.100 port:=12345 model:=m1013 gui:=false > $LOG 2>&1 &
for i in $(seq 1 60); do
  if grep -q "Connecting failure" $LOG; then echo "FIRST ATTEMPT FAILED - stopping"; stop_all; grep -iE "refus|timeout|connect|auth" $LOG | head -8; exit 1; fi
  if grep -qE "AUTHORITY|Successfully switched|Configured and activated dsr_controller2" $LOG && ros2 service list 2>/dev/null | grep -q get_current_posx; then echo "CONNECTED after ~${i}s"; break; fi
  sleep 1
done
sleep 2
grep -iE "AUTHORITY|STANDBY|version|Connected|ERROR|DENY" $LOG | head -15
echo "--- robot mode (0=manual,1=auto):"; timeout 10 ros2 service call /dsr01/system/get_robot_mode dsr_msgs2/srv/GetRobotMode 2>&1 | tail -1
echo "--- robot state:"; timeout 10 ros2 service call /dsr01/system/get_robot_state dsr_msgs2/srv/GetRobotState 2>&1 | tail -1
echo "--- pose:"; timeout 10 ros2 service call /dsr01/aux_control/get_current_posx dsr_msgs2/srv/GetCurrentPosx "{ref: 0}" 2>&1 | tail -1
echo "--- joints:"; timeout 10 ros2 service call /dsr01/aux_control/get_current_posj dsr_msgs2/srv/GetCurrentPosj 2>&1 | tail -1
