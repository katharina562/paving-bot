#!/bin/bash
# Start ROS 2 connection to the real Doosan M1013 exactly the way that works on this laptop.
# Usage: ~/hackathon/robot.sh        (add "gui" to also open RViz)   Stop: Ctrl+C
source ~/hackathon/ros_env.sh
GUI=false; [ "$1" = "gui" ] && GUI=true
echo "RMW=$RMW_IMPLEMENTATION  robot=192.168.137.100  rviz=$GUI"
if pgrep -f "[r]os2_control_node" >/dev/null; then echo "A robot driver is already running on this PC - stop it first (Ctrl+C in its terminal)."; exit 1; fi
exec ros2 launch dsr_bringup2 dsr_bringup2_rviz.launch.py mode:=real host:=192.168.137.100 port:=12345 model:=m1013 gui:=$GUI
