# ROS 2 env for this laptop. WSL runs in mirrored networking (needed for the Doosan controller login),
# which breaks FastDDS inside WSL, so ROS uses CycloneDDS pinned to loopback.
source /opt/ros/jazzy/setup.bash
source ~/ros2_ws/install/setup.bash
unset ROS_AUTOMATIC_DISCOVERY_RANGE ROS_STATIC_PEERS FASTRTPS_DEFAULT_PROFILES_FILE
export ROS_DOMAIN_ID=0
if [ -f /opt/ros/jazzy/lib/librmw_cyclonedds_cpp.so ]; then
  export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
  export CYCLONEDDS_URI=file://$HOME/hackathon/cyclonedds_lo.xml
else
  echo "WARNING: CycloneDDS not installed - run: sudo apt install -y ros-jazzy-rmw-cyclonedds-cpp" >&2
fi
