#!/bin/bash
source ~/hackathon/ros_env.sh
export ROS_DOMAIN_ID=55
echo "env: $(env | grep -E '^ROS_(AUTO|DOMAIN|STATIC|LOCAL)' | tr '\n' ' ')"
timeout 28 ros2 topic pub -r 2 /ddstest std_msgs/msg/String "{data: hi}" > /dev/null 2>&1 &
timeout 25 ros2 topic echo --once /ddstest 2>&1 | head -2 || true
wait
echo "--- with FastDDS shared-memory only:"
cat > /tmp/shm_only.xml <<'X'
<?xml version="1.0" encoding="UTF-8" ?>
<profiles xmlns="http://www.eprosima.com/XMLSchemas/fastRTPS_Profiles">
  <transport_descriptors><transport_descriptor><transport_id>shm</transport_id><type>SHM</type></transport_descriptor>
  <transport_descriptor><transport_id>udp</transport_id><type>UDPv4</type><interfaceWhiteList><address>127.0.0.1</address></interfaceWhiteList></transport_descriptor></transport_descriptors>
  <participant profile_name="p" is_default_profile="true"><rtps><userTransports><transport_id>shm</transport_id><transport_id>udp</transport_id></userTransports><useBuiltinTransports>false</useBuiltinTransports></rtps></participant>
</profiles>
X
export FASTRTPS_DEFAULT_PROFILES_FILE=/tmp/shm_only.xml
timeout 28 ros2 topic pub -r 2 /ddstest std_msgs/msg/String "{data: hi2}" > /dev/null 2>&1 &
timeout 25 ros2 topic echo --once /ddstest 2>&1 | head -2 || true
wait
