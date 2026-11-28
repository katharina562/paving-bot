import sys, time, rclpy
from rclpy.qos import QoSProfile, DurabilityPolicy, ReliabilityPolicy
from std_msgs.msg import String
size = int(sys.argv[2]); role = sys.argv[1]
qos = QoSProfile(depth=1, durability=DurabilityPolicy.TRANSIENT_LOCAL, reliability=ReliabilityPolicy.RELIABLE)
rclpy.init(); n = rclpy.create_node(f"big_{role}")
if role == "pub":
    p = n.create_publisher(String, "/bigtest", qos); p.publish(String(data="x"*size))
    end = time.time() + 30
    while time.time() < end: rclpy.spin_once(n, timeout_sec=0.5)
else:
    got = []; n.create_subscription(String, "/bigtest", lambda m: got.append(len(m.data)), qos)
    t0 = time.time()
    while not got and time.time() - t0 < 25: rclpy.spin_once(n, timeout_sec=0.5)
    print(f"size {size}: " + (f"received {got[0]} bytes after {time.time()-t0:.1f}s" if got else "NOT received in 25s"))
