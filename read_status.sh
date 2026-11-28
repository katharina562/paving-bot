#!/bin/bash
# Read-only status of the real robot (needs start_real.sh running).
source ~/hackathon/ros_env.sh
echo "--- robot mode (0=manual, 1=auto):"; timeout 15 ros2 service call /dsr01/system/get_robot_mode dsr_msgs2/srv/GetRobotMode 2>&1 | grep -E "Response|response|success|Error|error|waiting" | tail -2
echo "--- robot state (1=standby):";       timeout 15 ros2 service call /dsr01/system/get_robot_state dsr_msgs2/srv/GetRobotState 2>&1 | grep -E "Response|response|success|Error|error|waiting" | tail -2
echo "--- pose x,y,z [mm] rx,ry,rz [deg]:"; timeout 15 ros2 service call /dsr01/aux_control/get_current_posx dsr_msgs2/srv/GetCurrentPosx "{ref: 0}" 2>&1 | grep -E "Response|response|success|Error|error|waiting" | tail -2
echo "--- joints [deg]:";                   timeout 15 ros2 service call /dsr01/aux_control/get_current_posj dsr_msgs2/srv/GetCurrentPosj 2>&1 | grep -E "Response|response|success|Error|error|waiting" | tail -2
