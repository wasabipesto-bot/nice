import sys, os, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from tree_test import lists, valid
from check_q import root_len
b = 100; L = root_len(b); s = L // 2; e = L - 2 * s; B = b ** s; n = s + e
Zsq = set(range(50, 95)); Zcu = set(range(1, 46))
rnd = random.Random(4)
X = 0
for j in range(n):
    kids = []
    stats = [0, 0, 0, 0]
    for d in range(1 if j == 0 else 0, b):
        sq, cu = lists(b, s, B, n, X * b + d, j + 1)
        a = len(set(sq)) == len(sq) and len(set(cu)) == len(cu)
        zs = all(x in Zsq for x in sq); zc = all(x in Zcu for x in cu)
        stats[0] += a; stats[1] += zs; stats[2] += zc; stats[3] += a and zs and zc
        if a and zs and zc:
            kids.append((X * b + d, sq, cu))
    print(j, "nodup", stats[0], "sq-in-zone", stats[1], "cu-in-zone", stats[2], "all", stats[3])
    if not kids:
        break
    X, sq, cu = rnd.choice(kids)
    print("   chose", X, "sq", sq, "cu", cu)
