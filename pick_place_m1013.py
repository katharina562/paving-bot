#!/usr/bin/env python3
"""Grip test: suction ON, lift stone, turn base, put down, suction OFF.
START: suction cup sits flat on the stone. All moves are relative to the start pose,
the arm never goes lower than where it starts."""
import rclpy
import DR_init

SUCTION_OUTPUT = 12   # Controller Digital Output for the suction valve
LIFT_MM = 100         # how high the stone is lifted
TURN_DEG = 15         # how far the base turns to the side

rclpy.init()
node = rclpy.create_node("grip_test", namespace="dsr01")
DR_init.__dsr__id = "dsr01"
DR_init.__dsr__model = "m1013"
DR_init.__dsr__node = node
from DSR_ROBOT2 import (movel, movej, wait, set_digital_output, get_current_posx,
                        ON, OFF, DR_BASE, DR_MV_MOD_REL)

log = node.get_logger().info

def suction(on):
    set_digital_output(SUCTION_OUTPUT, ON if on else OFF)
    log(f"suction {'ON' if on else 'OFF'}")
    wait(1.5)   # time for vacuum to build up / release

def up(mm):
    movel([0, 0, mm, 0, 0, 0], vel=30, acc=30, ref=DR_BASE, mod=DR_MV_MOD_REL)

def down(mm):
    movel([0, 0, -mm, 0, 0, 0], vel=20, acc=20, ref=DR_BASE, mod=DR_MV_MOD_REL)

def turn(deg):
    movej([deg, 0, 0, 0, 0, 0], vel=10, acc=10, mod=DR_MV_MOD_REL)

log(f"start pose: {get_current_posx()}")

suction(True)        # 1. grip
up(LIFT_MM)          # 2. lift stone
turn(TURN_DEG)       # 3. turn to the side
down(LIFT_MM)        # 4. put down (same height as start)
suction(False)       # 5. release
up(LIFT_MM)          # 6. move cup away from stone
turn(-TURN_DEG)      # 7. turn back

log("done")
rclpy.shutdown()