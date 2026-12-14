# Tests A-D of the c6c2 answer 1 at one (k, m). Usage: t1_reset.py k m [s]
import sys, os, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from reset_lib import build, solve_T, make_n, make_n2
from c6lib_local import nlen, digits
k, m = int(sys.argv[1]), int(sys.argv[2]); HEAD = sys.argv[3]; DISC = int(sys.argv[4]); s = None
t0 = time.time()
C = solve_T(build(k, m, s))
p, s, E, b = C['p'], C['s'], C['E'], C['b']
print(f"head={HEAD} disc={DISC} k={k} m={m} P={C['P']} N={C['N']} s={s} E={E} L={C['L']} V={C['V']} m/s={m/s:.3f} m^2/p={m*m/p:.4f} v={C['v']} a={C['a']} c={C['c']} S={C['S']}")
# Test A: fields of W
W = C['W']; bad = 0
d = (C['S'] - C['a'] - C['c']) % p
for t, w in enumerate(W):
    a, i = divmod(t, s)
    want_w = [(C['a'] + i) % p, (d - 2 * i) % p, (C['c'] + i) % p][a]
    u0 = [1, -2, 1][a]; va = C['v'][a]
    want = (u0 + p * va + p * p * want_w) % (p ** 3)
    if w != want: bad += 1
print("TestA mismatches", bad, "of", len(W))
# full root
for e in (None,):
    n, G = (make_n if HEAD == 'asgiven' else make_n2)(C, e)
    sq = n * n; cu = sq * n
    ls, lc = nlen(sq, k), nlen(cu, k)
    print("len n", nlen(n, k), "L", C['L'], "ls+lc", ls + lc, "b", b, "in I_b", ls + lc == b)
dsq = digits(sq, k); dcu = digits(cu, k)
Sset = set(dsq); Cset = set(dcu); Dn = len(Sset | Cset)
print(f"D={Dn} D/b={Dn/b:.5f} square {len(Sset)/b:.4f} cube {len(Cset)/b:.4f} overlap {len(Sset&Cset)/b:.4f}")
# gap blocks
def blocks(dg, nb, top):
    out = []
    for t in range(nb):
        hi = top - t * m  # positions [hi-m, hi)
        row = [dg[pos] for pos in range(hi - 1, hi - m - 1, -1)]  # r=0 at high end
        out.append(row)
    return out
cb = blocks(dcu, 3 * s, 3 * E); sb = blocks(dsq, 2 * s, 2 * E)
for a in range(3):
    vals = [cb[a * s + i][r] for i in range(s) for r in range(m - DISC)]
    # column test: distinct per fixed r
    colrep = sum(s - len(set(cb[a * s + i][r] for i in range(s))) for r in range(m - DISC))
    print(f"cube third {a}: positions {len(vals)} distinct {len(set(vals))} ratio {len(set(vals))/len(vals):.4f} column repeats {colrep}")
for a in range(2):
    vals = [sb[a * s + i][r] for i in range(s) for r in range(m - DISC)]
    print(f"square half {a}: positions {len(vals)} distinct {len(set(vals))} ratio {len(set(vals))/len(vals):.4f}")
gs = set(v for a in range(2) for i in range(s) for v in sb[a*s+i][:m-DISC])
gc = set(v for a in range(3) for i in range(s) for v in cb[a*s+i][:m-DISC])
print(f"gap sets: square {len(gs)/b:.4f} cube {len(gc)/b:.4f} union {len(gs|gc)/b:.4f}; gap positions/b {(5*s*(m-DISC))/b:.4f}")
print(f"time {time.time()-t0:.1f}s")
