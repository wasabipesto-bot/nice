# Exact big-integer D/b of the c6c2 construction (corrected head; parity as answered or fixed) at small composite k.
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from c6lib_local import nlen, digits
for k, ms in ((9, (7, 73)), (11, (23, 89)), (15, (7, 31, 151, 217, 1057))):
    for par in ('answer', 'fix'):
        os.environ['C6C2_PARITY'] = par
        import importlib, reset_lib, t3_fast; importlib.reload(reset_lib); importlib.reload(t3_fast)
        for m in ms:
            try:
                C = t3_fast.solve(reset_lib.build(k, m))
            except Exception as e:
                print(k, m, par, "build failed:", type(e).__name__, e); continue
            if C['s'] < 1: print(k, m, par, "s<1"); continue
            n, _ = reset_lib.make_n2(C)
            ok = nlen(n * n, k) + nlen(n ** 3, k) == (1 << k)
            D = len(set(digits(n * n, k)) | set(digits(n ** 3, k)))
            print(f"k={k} m={m} parity={par} s={C['s']} inIb={ok} D/b={D/(1<<k):.4f}")
