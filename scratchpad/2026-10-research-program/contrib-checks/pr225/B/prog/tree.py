# Referee B, PR 225, point (h) part 1: the averaging tree rebuilt from the notes' recipe, against the kernel
# K_U written from O's definition (offset-words NOTES §2 / §3.3), exact rationals, every pair of strings.
# Python standard library only. Memory bound set inside the script.
import itertools, resource, sys
from fractions import Fraction as Fr

LIMIT = 2_000_000_000
try:
    resource.setrlimit(resource.RLIMIT_AS, (LIMIT, LIMIT))
    print("memory bound: RLIMIT_AS set")
except Exception as e:
    print("memory bound: RLIMIT_AS refused (", type(e).__name__, "); ru_maxrss guard used")

def rss_guard():
    if resource.getrusage(resource.RUSAGE_SELF).ru_maxrss > LIMIT:  # bytes on macOS
        print("ABORT: memory guard"); sys.exit(2)

def falling(m, k):
    v = 1
    for j in range(k):
        v *= (m - j)
    return v

# ---- O's weight, written directly from O §2 (retained prefix, bins = residue mod R, m_0 = p-1) ----
def K_direct(p, R, U, x, y):
    L = list(x) + list(y)
    if any(d == 0 or d in U for d in L):
        return Fr(0)
    if len(set(L)) < len(L):
        return Fr(0)
    cnt = {}
    for d in L:
        cnt[d % R] = cnt.get(d % R, 0) + 1
    w = Fr(1)
    for c, k in cnt.items():
        if k > p // 2:
            return Fr(0)
        m = p - 1 if c == 0 else p
        w *= Fr(p ** k, falling(m, k))
    return w

# ---- the tree, from the notes' recipe (rows, letter coins, allowed atom), parametrised for mutants ----
class Cfg:
    def __init__(self, a35=Fr(3, 5), b53=Fr(5, 3), avail0=None, cut=None, coin2=2, rowlim_shift=0):
        self.a35, self.b53, self.avail0, self.cut, self.coin2, self.rowlim_shift = a35, b53, avail0, cut, coin2, rowlim_shift

def Fc(p, m, k, cut):
    if k > cut:
        return Fr(0)
    d = falling(m, k)
    if d <= 0:
        return None  # undefined (only possible in mutants)
    return Fr(p ** k, d)

def components(p, R, U, x, y, cfg):
    """Return list of components; each a list of leaves (prob, g, f) with g a function of x only, f of y only."""
    b = p * R
    n = len(x)
    cut = p // 2 if cfg.cut is None else cfg.cut
    comps = []
    # allowed atom: injective and avoids U ∪ {0}, each side separately
    Ux = set(U) | {0}
    okx = 1 if (len(set(x)) == len(x) and all(d not in Ux for d in x)) else 0
    oky = 1 if (len(set(y)) == len(y) and all(d not in Ux for d in y)) else 0
    comps.append([(Fr(1), Fr(okx), Fr(oky))])
    # letter coins, one per digit of the whole alphabet
    def pas(k):
        return Fr(1) if k == 0 else Fr(cfg.coin2, 2 ** k)
    def mis(k):
        return Fr(1) if k == 0 else Fr(0)
    for d in range(b):
        a_ = x.count(d); b_ = y.count(d)
        comps.append([(Fr(1, 2), pas(a_), mis(b_)), (Fr(1, 2), mis(a_), pas(b_))])
    # bins: rows t = 1..n (prob 2^-t, fair sign), all tails prob 2^-n
    for c in range(R):
        m = (p - 1 if c == 0 else p) if (c != 0 or cfg.avail0 is None) else cfg.avail0
        def f(k, m=m):
            v = Fc(p, m, k, cut)
            return None if v is None else v / Fr(5) ** k
        a_ = sum(1 for d in x if d % R == c)
        b_ = sum(1 for d in y if d % R == c)
        nlim = n + cfg.rowlim_shift
        leaves = []
        fa, fb = f(a_), f(b_)
        if fa is None or fb is None:
            return None
        for t in range(1, nlim + 1):
            ft, ftb = f(t), f(t + b_)
            if ft is None or ftb is None:
                return None
            C = ftb - ft * fb
            for s in (1, -1):
                g = fa + s * cfg.a35 * (1 if a_ == t else 0)
                h = fb + s * cfg.b53 * Fr(2) ** t * C
                leaves.append((Fr(1, 2 ** t) / 2, g, h))
        leaves.append((Fr(1, 2 ** max(nlim, 0)), fa, fb))
        comps.append(leaves)
    return comps

def tree_avg(comps):
    tot = Fr(1)
    mx = Fr(0)
    for leaves in comps:
        s = sum(pr * g * h for pr, g, h in leaves)
        assert sum(pr for pr, _, _ in leaves) == 1
        tot *= s
        for pr, g, h in leaves:
            mx = max(mx, abs(g), abs(h))
    return tot, mx

def full_product(comps):
    """Enumerate the full product tree: every leaf is (prod of probs, prod of g's, prod of f's)."""
    tot = Fr(0); mx = Fr(0); nleaf = 0
    for combo in itertools.product(*comps):
        pr = Fr(1); g = Fr(1); h = Fr(1)
        for a, bg, bh in combo:
            pr *= a; g *= bg; h *= bh
        tot += pr * g * h; nleaf += 1
        mx = max(mx, abs(g), abs(h))
    return tot, mx, nleaf

def run(cases, Us_fn, cfg, label, stop_first=False, check_bound=True):
    fails = 0; bound_fails = 0; tested = 0; mx_all = Fr(0)
    stats = {"nonzeroK": 0, "beyond_cut": 0, "cross_rep": 0, "internal_rep": 0, "bin0_used": 0, "empty_bin": 0, "zero_in": 0}
    first = None
    for (p, R, n, m) in cases:
        b = p * R
        for U in Us_fn(b):
            for x in itertools.product(range(b), repeat=n):
                for y in itertools.product(range(b), repeat=m):
                    comps = components(p, R, U, x, y, cfg)
                    K = K_direct(p, R, U, x, y)
                    if comps is None:
                        fails += 1
                        if first is None: first = (p, R, n, m, sorted(U), x, y, "undefined factor")
                        continue
                    avg, mx = tree_avg(comps)
                    tested += 1
                    mx_all = max(mx_all, mx)
                    if avg * 10 ** (n + m) != K:
                        fails += 1
                        if first is None: first = (p, R, n, m, sorted(U), x, y, str(avg * 10 ** (n + m)), str(K))
                    if mx > 1:
                        bound_fails += 1
                        if first is None: first = (p, R, n, m, sorted(U), x, y, "leaf factor", str(mx))
                    if K != 0: stats["nonzeroK"] += 1
                    Lst = list(x) + list(y)
                    cnt = {}
                    for d in Lst: cnt[d % R] = cnt.get(d % R, 0) + 1
                    if any(k > p // 2 for k in cnt.values()): stats["beyond_cut"] += 1
                    if set(x) & set(y): stats["cross_rep"] += 1
                    if len(set(x)) < len(x) or len(set(y)) < len(y): stats["internal_rep"] += 1
                    if 0 in cnt: stats["bin0_used"] += 1
                    if len(cnt) < R: stats["empty_bin"] += 1
                    if 0 in Lst: stats["zero_in"] += 1
                    clean = len(set(Lst)) == len(Lst) and all(d != 0 and d not in U for d in Lst)
                    if clean and any(k > p // 2 for k in cnt.values()): stats["clean_beyond_cut"] = stats.get("clean_beyond_cut", 0) + 1
                    if clean and cnt and max(cnt.values()) == p // 2: stats["clean_at_cut"] = stats.get("clean_at_cut", 0) + 1
                    if clean and len(cnt) < R and K != 0: stats["nonzeroK_empty_bin"] = stats.get("nonzeroK_empty_bin", 0) + 1
                    if K != 0 and 0 in cnt: stats["nonzeroK_bin0"] = stats.get("nonzeroK_bin0", 0) + 1
                    if K != 0 and set(x) and set(y) and any(d % R == e % R for d in x for e in y): stats["nonzeroK_shared_bin"] = stats.get("nonzeroK_shared_bin", 0) + 1
                    if stop_first and (fails or bound_fails):
                        print(f"[{label}] FIRST FAILURE {first}")
                        return
            rss_guard()
    print(f"[{label}] pairs tested {tested}, identity failures {fails}, leaf>1 failures {bound_fails}, "
          f"max |factor| on a leaf {mx_all} ({float(mx_all):.4f})")
    print(f"[{label}] coverage {stats}")
    if first: print(f"[{label}] first failure {first}")

def Us_main(b):
    out = [frozenset(), frozenset({0}), frozenset({1 % b})]
    if b > 2: out.append(frozenset({0, b - 1}))
    return out

if __name__ == "__main__":
    mode = sys.argv[1]
    if mode in ("main", "main2"):
        budget = 4000 if mode == "main" else 30000
        cases = []
        for (p, R) in [(1, 3), (2, 1), (2, 2), (3, 1), (2, 3), (3, 2), (4, 2), (5, 1), (7, 1), (3, 3), (5, 2)]:
            b = p * R
            L = 0
            while b ** (L + 1) <= budget: L += 1
            for tot in range(0, L + 1):
                for n in range(0, tot + 1):
                    cases.append((p, R, n, tot - n))
        print("cases (p,R,n,m):", len(cases), "max total length per (p,R):",
              {(p, R): max(n + m for (pp, RR, n, m) in cases if (pp, RR) == (p, R)) for (p, R) in set((c[0], c[1]) for c in cases)})
        run(cases, Us_main, Cfg(), mode)
    elif mode == "full":
        # full product tree enumerated, leaf by leaf, on small alphabets
        tot_pairs = 0; bad = 0; mxall = Fr(0); leaves = 0
        for (p, R, n, m) in [(2, 1, 1, 1), (2, 2, 1, 1), (2, 2, 2, 1), (3, 1, 2, 1), (3, 2, 1, 1), (2, 3, 1, 1), (3, 2, 2, 1)]:
            b = p * R
            for U in [frozenset(), frozenset({1})]:
                for x in itertools.product(range(b), repeat=n):
                    for y in itertools.product(range(b), repeat=m):
                        comps = components(p, R, U, x, y, Cfg())
                        avg, mx, nl = full_product(comps)
                        tot_pairs += 1; leaves += nl
                        mxall = max(mxall, mx)
                        if avg * 10 ** (n + m) != K_direct(p, R, U, x, y) or mx > 1:
                            bad += 1
        print(f"[full] pairs {tot_pairs}, leaves enumerated {leaves}, failures {bad}, max |product factor| {mxall}")
    elif mode == "mutants":
        budget = 1500
        cases = []
        for (p, R) in [(2, 1), (2, 2), (3, 1), (3, 2), (5, 1), (2, 3), (5, 2)]:
            b = p * R
            L = 0
            while b ** (L + 1) <= budget: L += 1
            for tot in range(0, L + 1):
                for n in range(0, tot + 1):
                    cases.append((p, R, n, tot - n))
        Us = lambda b: [frozenset()]
        run(cases, Us, Cfg(a35=Fr(4, 5)), "M1 3/5->4/5 (5/3 kept)", stop_first=False)
        run(cases, Us, Cfg(a35=Fr(4, 5), b53=Fr(5, 4)), "M1' 3/5->4/5, 5/3->5/4", stop_first=False)
        # M2 needs avail0 = p numerically per p, so run per p
        for p in (2, 3, 5):
            cs = [c for c in cases if c[0] == p]
            run(cs, Us, Cfg(avail0=p), f"M2 availability p in bin 0 (p={p})")
        for p in (2, 3, 5):
            cs = [c for c in cases if c[0] == p]
            run(cs, Us, Cfg(cut=p // 2 + 1), f"M3a cutoff floor(p/2)+1 (p={p})")
            if p // 2 >= 1:
                run(cs, Us, Cfg(cut=p // 2 - 1), f"M3b cutoff floor(p/2)-1 (p={p})")
        run(cases, Us, Cfg(coin2=1), "M4 letter coin without the factor 2")
        run(cases, Us, Cfg(rowlim_shift=-1), "M6 row limit n-1")
