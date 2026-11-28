#!/bin/bash
source ~/hackathon/ros_env.sh; export ROS_DOMAIN_ID=88
for s in 1000 200000; do
  timeout 32 python3 ~/hackathon/big_test.py pub $s & sleep 1
  timeout 28 python3 ~/hackathon/big_test.py sub $s; wait
done
