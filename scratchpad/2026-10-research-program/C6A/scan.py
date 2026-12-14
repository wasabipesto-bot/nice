# Scan: proved gap union G/b for every valid j (phases a, c in units p/180 from argv), admissible k in a range.
import sys, os, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from c6a_lib import *
from union import gap_union
k0, k1 = int(sys.argv[1]), int(sys.argv[2])
an, cn = (int(sys.argv[3]), int(sys.argv[4])) if len(sys.argv) > 4 else (8, 14)
for k in range(k0, k1 + 1):
    if k % 4 == 0: continue
    for j in valid_js(k):
        try:
            P = setup(k, j, a_num=an, c_num=cn)
        except AssertionError:
            continue
        if P['m'] > 4 * (1 << (k // 3 + 2)) or P['s'] < 2: continue
        t = time.time()
        r = gap_union(P)
        print(f"k={k} j={j} m={P['m']} s={P['s']} V={P['V']} delta={P['delta']} G/b={r['G']/P['b']:.5f} "
              f"S/b={r['S']/P['b']:.4f} C/b={r['C']/P['b']:.4f} used={(r['ncube']+r['nsq'])/P['b']:.4f} t={time.time()-t:.1f}s", flush=True)
