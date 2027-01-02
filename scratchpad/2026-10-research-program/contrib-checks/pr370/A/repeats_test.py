"""Referee A, pull request 370: exact tests of the chord/start argument (distance, repeat_count),
its mutants, the loss 2#H, and the arithmetic of local_count. Standard library, exact integers and Fractions."""
import sys
from fractions import Fraction as F
from math import isqrt

out = []
def say(*a):
    s = " ".join(str(x) for x in a)
    out.append(s); print(s, flush=True)

# ---------- Part 0: the chord inequality over integers ----------
bad = 0
for K in range(1, 301):
    for d in range(0, 700):
        lhs = K*(F(d) - F(1, 2)) < (K-1)*(F(d) + F(1, 2))
        if lhs != (d <= K-1):
            bad += 1
say("P0 chord inequality K(d-1/2)<(K-1)(d+1/2) <=> d<=K-1, K in 1..300, d in 0..699: mismatches", bad)

# ---------- Part 1: linear slow map G(x)=c*x+beta (offsets in units), c=1-1/K exactly ----------
def cand_lin(c, beta, n, half):
    """indices i in [0,n) with some x in [i,i+w) and c*x+beta in [i,i+w), w=1/2 (half) or 1."""
    w = F(1, 2) if half else F(1)
    R = []
    for i in range(n):
        lo = max(F(i), (i-beta)/c)
        hi = min(i+w, (i+w-beta)/c)
        if lo < hi:
            R.append(i)
    return R

worst = {}
mut_half = {}
for K in (2, 3, 4, 5, 8, 16, 32, 64):
    c = 1-F(1, K)
    n = 6*K+10
    best = -1; bestm = -1; cnt = 0; cntm = 0
    for t in range(0, 400):
        beta = 1+F(4*t, 400)              # diagonal crossing x* = beta*K in [K, 5K]
        R = cand_lin(c, beta, n, True)
        if R:
            best = max(best, R[-1]-R[0]); cnt = max(cnt, len(R))
        Rm = cand_lin(c, beta, n, False)
        if Rm:
            bestm = max(bestm, Rm[-1]-Rm[0]); cntm = max(cntm, len(Rm))
    worst[K] = (best, cnt); mut_half[K] = (bestm, cntm)
    say(f"P1 K={K} slope 1-1/K (Away with equality): max j-i over first-half starts = {best} (claim < {K}),"
        f" max count {cnt} (claim <= {K}); MUTANT whole unit instead of first half: max j-i = {bestm}, count {cntm}")
# slope exactly one: G(x)=x
R1 = cand_lin(F(1), F(0), 100, True)
say("P1 slope one, G(x)=x, 100 units: first-half repeat candidates =", len(R1))

# ---------- Part 2: power grids (the 368 Cover setting), exact ----------
def icbrt(n):
    x = int(round(n ** (1/3))) if n < 10**300 else 1 << ((n.bit_length()+2)//3)
    while x**3 > n: x -= 1
    while (x+1)**3 <= n: x += 1
    return x

class Pow:
    def __init__(self, q, m):
        self.q = q; self.m = m
    def gt(self, x, y):   # G(x) > y, x,y >= 0 rationals
        if self.q == 'a':   # q = 3/2 : G = x^{3/2} m^{-1/2}
            return x**3 > y*y*self.m
        return self.m*x*x > y**3   # q = 2/3 : G = m^{1/3} x^{2/3}
    def ge(self, x, y):
        if self.q == 'a':
            return x**3 >= y*y*self.m
        return self.m*x*x >= y**3
    def floorG(self, X):  # integer X
        if self.q == 'a':
            return isqrt(X**3 // self.m)
        return icbrt(self.m*X*X)
    def slope_ok(self, X):   # 2/3 <= G'(X) <= 1
        m = self.m
        if self.q == 'a':
            return 81*X >= 16*m and 9*X <= 4*m
        return 27*X >= 8*m and X <= m
    def away(self, X0, X1, K):  # K G'(t) <= K-1 on [X0,X1]
        m = self.m
        if self.q == 'a':   # G' increasing: check X1. (3/2)sqrt(X1/m) <= (K-1)/K
            return 9*X1*K*K <= 4*(K-1)**2*m
        return 8*m*K**3 <= 27*(K-1)**3*X0   # G' decreasing: check X0
    def kmin(self, X0, X1):
        if not self.away(X0, X1, 10**9):
            return None
        lo, hi = 1, 1
        while not self.away(X0, X1, hi): hi *= 2
        while lo < hi:
            mid = (lo+hi)//2
            if self.away(X0, X1, mid): hi = mid
            else: lo = mid+1
        return lo

def grid(b, B, qn):
    m = b*B
    G = Pow(qn, m)
    assert m >= 10000 and b <= B
    half = F(1, 2)
    stats = dict(blocks=0, cand=0, pairs=0, pair_fail=0, block_fail=0, maxratio=F(0), maxgap_at=None,
                 mut_fail=0, mut_inst=None, nonmono=0, loss2=None, tightK=0)
    P0 = -(-B//8)
    for P in range(P0, B):          # Row: B/8 <= P, P+1 <= B
        runs = []; cur = None
        for r in range(b):
            X = b*P+r
            if not (G.slope_ok(X) and G.slope_ok(X+1)):
                cur = None; continue
            fl = G.floorG(X); Q = fl//b
            if G.gt(F(X+1), F(b*(Q+1))):
                cur = None; continue
            if cur is not None and cur[0] == Q and cur[2] == r:
                cur[2] = r+1
            else:
                cur = [Q, r, r+1]; runs.append(cur)
        for Q, u, v in runs:
            stats['blocks'] += 1
            C = []; Cm = []; lab = []
            for i in range(u, v):
                X = b*P+i
                # first-half starts: exists x in [X, X+1/2) with G(x) in [bQ+i, bQ+i+1/2)
                if G.gt(F(X)+half, F(b*Q+i)) and not G.ge(F(X), F(b*Q+i)+half):
                    C.append(i)
                # mutant: whole units
                if G.gt(F(X+1), F(b*Q+i)) and not G.ge(F(X), F(b*Q+i+1)):
                    Cm.append(i)
                lab.append(G.floorG(X) - b*Q)     # proxy label: left end of the unit
            stats['cand'] += len(C)
            for a in range(len(lab)-1):
                if not lab[a] < lab[a+1]: stats['nonmono'] += 1
            for x in range(len(C)):
                for y in range(x+1, len(C)):
                    i, j = C[x], C[y]
                    k = G.kmin(b*P+i, b*P+j+1)
                    stats['pairs'] += 1
                    if k is None: continue
                    if not j-i < k: stats['pair_fail'] += 1
                    rat = F(j-i, k)
                    if rat > stats['maxratio']:
                        stats['maxratio'] = rat; stats['maxgap_at'] = (P, Q, i, j, k)
                    if j-i == k-1: stats['tightK'] += 1
            if C:
                k = G.kmin(b*P+u, b*P+v)
                if k is not None and len(C) > k: stats['block_fail'] += 1
            for x in range(len(Cm)):
                for y in range(x+1, len(Cm)):
                    i, j = Cm[x], Cm[y]
                    k = G.kmin(b*P+i, b*P+j+1)
                    if k is not None and j-i >= k:
                        stats['mut_fail'] += 1
                        if stats['mut_inst'] is None: stats['mut_inst'] = (P, Q, i, j, k)
            if stats['loss2'] is None:
                # a digit h equal to one index i and to the proxy label of another index j
                idx = list(range(u, v))
                pos = {s: t for t, s in zip(idx, lab)}
                for i in idx:
                    if i in pos and pos[i] != i:
                        stats['loss2'] = (P, Q, i, pos[i]); break
    return stats

for b, B in ((216, 216), (400, 400), (100, 800)):
    for qn, name in (('a', 'q=3/2 (fast t^2)'), ('b', 'q=2/3 (fast t^3)')):
        s = grid(b, B, qn)
        say(f"P2 b={b} B={B} {name}: blocks {s['blocks']}, first-half repeat candidates {s['cand']}, candidate pairs {s['pairs']},"
            f" pairs with j-i >= Kmin(cut [i,j+1]) {s['pair_fail']}, blocks with #cand > Kmin(block) {s['block_fail']},"
            f" max (j-i)/Kmin {s['maxratio']} at (P,Q,i,j,Kmin)={s['maxgap_at']}, pairs with j-i = Kmin-1: {s['tightK']};"
            f" proxy labels non-increasing steps {s['nonmono']}; MUTANT whole-unit starts: failing pairs {s['mut_fail']},"
            f" first {s['mut_inst']}; digit charged twice (P,Q,i,j with label_j = i): {s['loss2']}")

# ---------- Part 3: arithmetic of local_count and its mutant ----------
# 0.006b <= #both <= #fresh + L, 1000 L <= b  =>  #fresh >= 0.005b (exact, all integers b, L)
bad = 0
for b in range(1, 20001):
    for L in (b//1000, ):
        both = -(-6*b//1000)
        fresh_min = both - L
        if F(fresh_min) < F(5*b, 1000): bad += 1
say("P3 local_count arithmetic: b in 1..20000, worst case #both=ceil(0.006b), L=floor(b/1000): failures", bad)
b = 999000; L = 1000; both = 5994; fresh = both-L
say(f"P3 MUTANT 1000 -> 999: b={b}, K+2#H={L} (999*{L}<={b}), #both={both}=0.006b, #fresh={fresh} < 0.005b={F(5*b,1000)}:",
    F(fresh) < F(5*b, 1000))
T = 60000
thr = (32*T**4)**5
say("P3 threshold (32*60000^4)^5 =", thr, "digits", len(str(thr)))
open(sys.argv[1] if len(sys.argv) > 1 else "repeats_out.txt", "w").write("\n".join(out)+"\n")
