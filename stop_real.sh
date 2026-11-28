#!/bin/bash
pkill -INT -f "[d]sr_bringup2_rviz"; sleep 3
pkill -9 -f "[r]os2_control_node|[d]sr_bringup2|[r]obot_state_pub|[s]pawner"
echo stopped
