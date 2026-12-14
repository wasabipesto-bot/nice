import sys, os, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from c6a_lib import *
from bigdec import powers_digits
k = int(sys.argv[1])
P = setup(k, int(sys.argv[2]))
n = make_n(P)
t = time.time(); d2, d3 = powers_digits(n, k); t1 = time.time() - t
t = time.time(); n2 = n * n; n3 = n2 * n; t2 = time.time() - t
mask = (1 << k) - 1
ok2 = all(((n2 >> (k*i)) & mask) == d2[i] for i in range(len(d2))) and n2.bit_length() <= k*len(d2) and d2[-1] != 0
ok3 = all(((n3 >> (k*i)) & mask) == d3[i] for i in range(len(d3))) and n3.bit_length() <= k*len(d3)
print(k, len(d2), len(d3), ok2, ok3, f"dec {t1:.2f}s int {t2:.2f}s")
