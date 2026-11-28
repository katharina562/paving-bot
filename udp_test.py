import socket, struct
def test(name, dst, mcast=False):
    r = socket.socket(socket.AF_INET, socket.SOCK_DGRAM); r.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    r.bind(("", 7650)); r.settimeout(2)
    if mcast:
        r.setsockopt(socket.IPPROTO_IP, socket.IP_ADD_MEMBERSHIP, struct.pack("4s4s", socket.inet_aton(dst), socket.inet_aton("127.0.0.1")))
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    if mcast:
        s.setsockopt(socket.IPPROTO_IP, socket.IP_MULTICAST_IF, socket.inet_aton("127.0.0.1"))
        s.setsockopt(socket.IPPROTO_IP, socket.IP_MULTICAST_LOOP, 1)
    s.sendto(b"ping", (dst, 7650))
    try: r.recv(10); print(name, "OK")
    except Exception as e: print(name, "FAIL", e)
    r.close(); s.close()
test("unicast 127.0.0.1", "127.0.0.1")
test("multicast 239.255.0.1 on lo", "239.255.0.1", True)
