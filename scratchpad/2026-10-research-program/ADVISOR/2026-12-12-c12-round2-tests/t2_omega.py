"""T2 (round-2 Section 3, omega-omega pair): for core bases (M = 2P, P = 1 mod 3 prime) and the two admissible
non-(m-2) digits x1, x2 (p odd), for words (a, c) in {(x1, x2), (x2, x1)} and u with min(u, v) >= 0.293 M:
the four square segments restricted to relative positions j in I = (0.002M, 0.290M) (bottom: j; next from bottom: v + j;
next from top: L + v - 1 - j; top: 2L - 1 - j).  Claim (P >= 12,500): two of them share a digit.
Mode 'sample': nu evenly spaced u per pair.  Mode 'measured': the 9 measured end-passing omega-omega words, every u."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from core import core_bases, admissible
from sqdig import terms, sq_digit
def segs(b, a, c, u, v):
    m = b-1; M = m//4; L = u+v; T = terms(b, a, c, u, v)
    J = range(int(0.002*M)+1, int(0.290*M))
    pos = [[j for j in J], [v+j for j in J], [L+v-1-j for j in J], [2*L-1-j for j in J]]
    out = []
    for P_ in pos:
        s = {}
        for k in P_:
            d = sq_digit(b, T, k)
            if d is not None: s[d] = s.get(d, 0) + 1
        out.append(s)
    return out
def check(b, a, c, u, v):
    S = segs(b, a, c, u, v)
    cross = [(i, j, len(S[i].keys() & S[j].keys())) for i in range(4) for j in range(i+1, 4)]
    within = sum(1 for s in S for x in s.values() if x > 1)
    return cross, within
if __name__ == "__main__":
    mode = sys.argv[1]
    if mode == 'sample':
        lo, hi, nu = int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]); words = fails = 0; mincross = None
        for b in core_bases(lo, hi):
            m = b-1; M = m//4; L = -(-b//5)
            adm = [f for f in admissible(b) if f[0] != m-2]
            assert len(adm) == 2, (b, adm)
            x1, x2 = adm[0][0], adm[1][0]
            umin = -(-int(0.293*M*1000)//1000); umin = max(umin, int(0.293*M)+1)
            us = [u for u in range(umin, L-umin+1)]
            if not us: continue
            step = max(1, len(us)//nu)
            for (a, c) in ((x1, x2), (x2, x1)):
                for u in us[::step]:
                    v = L-u; cross, within = check(b, a, c, u, v); words += 1
                    tot = sum(x[2] for x in cross)
                    mincross = tot if mincross is None else min(mincross, tot)
                    if tot == 0: fails += 1; print("NO CROSS COLLISION", b, a, c, u, v, cross, within, flush=True)
            print("base", b, "P", M//2, "done", flush=True)
        print("words", words, "with no cross-segment collision", fails, "min cross shared values", mincross)
    else:
        W = [(11385,4406,4134),(29385,12390,24342),(36969,22010,31254),(40185,38278,8138),(44505,23674,12550),
             (76377,44726,63818),(77049,61030,3242),(92745,43030,72902),(94713,69674,48714)]
        from lib import J, K
        for b, a, c in W:
            m = b-1; M = m//4; L = -(-b//5); Ka = K(b, a, L); Jc = J(b, c, L)
            res = []
            for u in range(max(1, L-Jc), min(Ka, L-1)+1):
                v = L-u; cross, within = check(b, a, c, u, v); res.append((u, sum(x[2] for x in cross), within))
            print(b, a, c, "P", M//2, "u range", res[0][0], res[-1][0], "min(u,v)/M", round(min(min(r[0], L-r[0]) for r in res)/M, 3),
                  "min cross shared", min(r[1] for r in res), "words", len(res), flush=True)
