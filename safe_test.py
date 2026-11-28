#!/usr/bin/env python3
"""Very simple, safe test: up 5 cm, turn base 10 deg and back, down again.
All moves are RELATIVE to the current pose, so the arm never goes below where it starts."""
import rclpy
import DR_init

rclpy.init()
node = rclpy.create_node("safe_test", namespace="dsr01")
DR_init.__dsr__id = "dsr01"
DR_init.__dsr__model = "m1013"
DR_init.__dsr__node = node
from DSR_ROBOT2 import movel, movej, get_current_posx, DR_BASE, DR_MV_MOD_REL

log = node.get_logger().info
log(f"start pose: {get_current_posx()}")

log("1/4 up 50 mm")
movel([0, 0, 50, 0, 0, 0], vel=20, acc=20, ref=DR_BASE, mod=DR_MV_MOD_REL)

log("2/4 turn base +10 deg")
movej([10, 0, 0, 0, 0, 0], vel=10, acc=10, mod=DR_MV_MOD_REL)

log("3/4 turn base back -10 deg")
movej([-10, 0, 0, 0, 0, 0], vel=10, acc=10, mod=DR_MV_MOD_REL)

log("4/4 down 50 mm (back to start)")
movel([0, 0, -50, 0, 0, 0], vel=20, acc=20, ref=DR_BASE, mod=DR_MV_MOD_REL)

log(f"end pose: {get_current_posx()}")
log("done")
rclpy.shutdown()
