# Referee B, PR 225, point (h) part 4: the transfer in the application, leaf by leaf.
# Delta_tree = 100^i * sum over the leaves of the FULL product tree of prob * T(g_leaf (x) f_leaf), where
# T(G (x) F) = E_y G(lower(y)) (F(upper(y)) - E_j F(upper_j(y))) is the unweighted difference of 223's form.
# Compared with Delta computed directly; records max over leaves of |T| and checks |Delta| <= 100^i * max|T|.
import itertools, os, resource, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as Fr
import delta

LIMIT = 2_000_000_000
def rss_guard():
    if resource.getrusage(resource.RUSAGE_SELF).ru_maxrss > LIMIT:
        print("ABORT: memory guard"); sys.exit(2)

def run(p, R, r, m, l, a0, U):
    i = r + m
    data = [(tuple(lo), tuple(up), [tuple(x) for x in refr]) for lo, up, refr, y in delta.O_paths(p, R, r, m, l, a0)]
    present = sorted(set(d for lo, up, refr in data for s in [lo, up] + refr for d in s))
    # leaves of each component as FUNCTIONS of the strings (coins do not depend on the strings)
    U0 = set(U) | {0}
    ok = lambda s: Fr(1) if (len(set(s)) == len(s) and all(d not in U0 for d in s)) else Fr(0)
    pas = lambda k: Fr(1) if k == 0 else Fr(2, 2 ** k)
    mis = lambda k: Fr(1) if k == 0 else Fr(0)
    comps = [[(Fr(1), ok, ok)]]
    for d in present:
        comps.append([(Fr(1, 2), lambda s, d=d: pas(s.count(d)), lambda s, d=d: mis(s.count(d))),
                      (Fr(1, 2), lambda s, d=d: mis(s.count(d)), lambda s, d=d: pas(s.count(d)))])
    n = 2 * r
    for c in range(R):
        mc = p - 1 if c == 0 else p
        def f(k, mc=mc):
            if k > p // 2: return Fr(0)
            return Fr(p ** k, delta.falling(mc, k)) / Fr(5) ** k
        cnt = lambda s, c=c: sum(1 for d in s if d % R == c)
        leaves = []
        for t in range(1, n + 1):
            for sg in (1, -1):
                g = lambda s, t=t, sg=sg, f=f, cnt=cnt: f(cnt(s)) + sg * Fr(3, 5) * (1 if cnt(s) == t else 0)
                h = lambda s, t=t, sg=sg, f=f, cnt=cnt: f(cnt(s)) + sg * Fr(5, 3) * 2 ** t * (f(t + cnt(s)) - f(t) * f(cnt(s)))
                leaves.append((Fr(1, 2 ** (t + 1)), g, h))
        leaves.append((Fr(1, 2 ** n), lambda s, f=f, cnt=cnt: f(cnt(s)), lambda s, f=f, cnt=cnt: f(cnt(s))))
        comps.append(leaves)
    # precompute component values on every string that occurs
    lows = sorted(set(lo for lo, _, _ in data)); ups = sorted(set([up for _, up, _ in data] + [x for _, _, rf in data for x in rf]))
    gv = [[{s: g(s) for s in lows} for (_, g, _) in comp] for comp in comps]
    fv = [[{s: h(s) for s in ups} for (_, _, h) in comp] for comp in comps]
    pr = [[q for (q, _, _) in comp] for comp in comps]
    tot = Fr(0); mxT = Fr(0); nleaf = 0; mxfac = Fr(0)
    idx_ranges = [range(len(c)) for c in comps]
    for combo in itertools.product(*idx_ranges):
        q = Fr(1); G = {s: Fr(1) for s in lows}; F = {s: Fr(1) for s in ups}
        for ci, li in enumerate(combo):
            q *= pr[ci][li]
            for s in lows: G[s] *= gv[ci][li][s]
            for s in ups: F[s] *= fv[ci][li][s]
        mxfac = max(mxfac, max(abs(v) for v in G.values()), max(abs(v) for v in F.values()))
        T = sum(G[lo] * (F[up] - sum(F[x] for x in rf) / len(rf)) for lo, up, rf in data) / len(data)
        tot += q * T; nleaf += 1; mxT = max(mxT, abs(T))
        if nleaf % 2000 == 0: rss_guard()
    D_tree = tot * 100 ** i
    D = delta.O_delta(p, R, r, m, l, a0, U)
    print(f"{(p,R,r,m,l)} a0={a0} U={sorted(U)}: leaves {nleaf}, Delta direct {D}, Delta via leaves {D_tree}, equal {D == D_tree}, "
          f"max leaf |factor| {mxfac}, max leaf |T| {float(mxT):.3e}, |Delta| <= 100^i max|T|: {abs(D) <= 100 ** i * mxT}")

if __name__ == "__main__":
    for args in [(3, 2, 1, 1, 1, 1, set()), (3, 2, 1, 1, 1, 2, {1}), (3, 2, 2, 1, 1, 1, set()), (5, 2, 1, 1, 1, 2, set()),
                 (5, 2, 1, 1, 1, 2, {1}), (5, 2, 1, 1, 1, 3, {0})]:
        run(*args)
