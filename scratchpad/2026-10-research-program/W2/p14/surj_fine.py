"""Fine optimisation of surj.py's family: for each (lam, e), precompute R_end, then take the smallest q
with C <= rate (Z decreases in q; C is convex in q with minimum at q = e)."""
import math, sys
sys.path.insert(0, '.')
from surj import R_end, KL, Z

def best(rate, cap, n=200, injective_only=False):
    out = (0,)
    for i in range(1, n+1):
        lam = cap*i/n
        es = [lam] if injective_only else [lam*j/n for j in range(1, n+1)]
        for e in es:
            base = .8 + .2*R_end(lam, e)
            budget = (rate - base)/.2/(1-lam)          # need KL(q||e) <= budget
            if budget < 0: continue
            # Z decreases in q: take the SMALLEST q in [0, e] with KL(q||e) <= budget (KL decreasing on [0, e])
            if KL(0.0, e) <= budget: q = 0.0
            else:
                lo, hi = 0.0, e
                for _ in range(80):
                    m = (lo+hi)/2
                    if KL(m, e) <= budget: hi = m
                    else: lo = m
                q = hi
            zz = Z(lam, e, q)
            if zz > out[0]: out = (zz, lam, e, q)
    return out

if __name__ == "__main__":
    for rate in (.85, .867):
      for cap in (.3326, 1/3, .45, .70, .999):
          s = best(rate, cap); t = best(rate, cap, n=4000, injective_only=True)
          print(f"rate {rate} cap {cap:.4f}: surjective-ends best Z={s[0]:.6f} (lam={s[1]:.4f}, e={s[2]:.4f}, q={s[3]:.4f}); "
                f"injective best Z={t[0]:.6f} (lam={t[1]:.4f}, q={t[3]:.4f})", flush=True)
