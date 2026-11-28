#!/bin/bash
source /opt/ros/jazzy/setup.bash
ros2 pkg prefix demo_nodes_cpp >/dev/null 2>&1 || { echo "demo_nodes_cpp missing"; exit 1; }
run() {
  ( export "$@"; export ROS_DOMAIN_ID=$((RANDOM%100+100))
    timeout 15 ros2 run demo_nodes_cpp talker >/dev/null 2>&1 &
    n=$(timeout 15 ros2 run demo_nodes_cpp listener 2>&1 | grep -c "I heard"); wait
    echo "$* -> heard $n msgs" )
}
run FASTDDS_BUILTIN_TRANSPORTS=UDPv4 ROS_AUTOMATIC_DISCOVERY_RANGE=LOCALHOST
run FASTDDS_BUILTIN_TRANSPORTS=UDPv4 ROS_AUTOMATIC_DISCOVERY_RANGE=SUBNET
run FASTDDS_BUILTIN_TRANSPORTS=UDPv4 ROS_AUTOMATIC_DISCOVERY_RANGE=OFF ROS_STATIC_PEERS=127.0.0.1

