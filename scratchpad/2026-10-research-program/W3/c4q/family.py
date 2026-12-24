"""C4Q: the separated families (Lemma S of W3/C4-Q.md) at concrete bases.

Lemma S: if b^e | x^3, b^(s+e) | 3x^2y and b^(2s+e) | 3xy^2 then n^3 = y^3 (mod b^(L+s)), so the window of (x, y)
is the window of (0, y): the digits of y^3 at positions L .. L+s-1.

A family is given by moduli Mx, My (x = 0 mod Mx, y = 0 mod My) chosen per prime power p^a || b with exponents
(alpha, gamma) satisfying, for every p (v = v_p(3)):
   3*alpha >= a*e,  2*alpha + gamma + v >= a*(s+e),  alpha + 2*gamma + v >= a*(2s+e).
Every pair of the family then has the window of its suffix (checked here pair by pair with the pinned definitions).

On a family, JoinPasses(x, y) <=> [x alive] and [y alive, window(y) avoids E(y)] and (i) and (ii) and
D(x) disjoint from S(y) := E(y) + digits of window(y).  An all-pass rectangle is then any X x Y of such entries with
residues r1 + r2 in R_b, the interval (i) for all pairs, and every D(x) disjoint from every S(y).

Usage: python3 -I family.py scan b_from b_to [cap]      family sizes for the best exponent choices
       python3 -I family.py rect b [cap] [Mx My]         enumerate one family, verify Lemma S on all pairs,
                                                         report the largest all-pass rectangle found (exact
                                                         frontier by closure when small; greedy zones otherwise)
"""
import sys, os, itertools, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from check_q import root_len, passes, forced, window, in_A


def factor(n):
    f, p = {}, 2
    while p * p <= n:
        while n % p == 0:
            f[p] = f.get(p, 0) + 1
            n //= p
        p += 1
    if n > 1:
        f[n] = f.get(n, 0) + 1
    return f


def params(b):
    L = root_len(b); s = L // 2; e = L - 2 * s
    return L, s, e, b ** s, b ** (s + e)


def choices(b):
    """All (Mx, My) from per-prime minimal alpha for each gamma (gamma in 0 .. a(2s+e))."""
    L, s, e, B, U = params(b)
    f = factor(b)
    per = []
    fl = list(f.items())
    for p, a in fl:
        v = 1 if p == 3 else 0
        opts = []
        for gam in range(0, a * (2 * s + e) + 1):
            alpha = 0
            while not (3 * alpha >= a * e and 2 * alpha + gam + v >= a * (s + e) and alpha + 2 * gam + v >= a * (2 * s + e)):
                alpha += 1
            opts.append((p ** alpha, p ** gam, alpha, gam, a))
        per.append(opts)
    out = []
    for combo in itertools.product(*per):
        Mx = My = 1
        for mx, my, al, ga, a in combo:
            Mx *= mx; My *= my
        # necessary liveness conditions: (Ly) some p^a with p^a not dividing y^2 (else digit 0 of y^2 and y^3
        # are both 0); (Lx) v_b(x) <= s/2 (else the top s digits of x^2 contain two zeros)
        if not any(2 * ga < a for mx, my, al, ga, a in combo):
            continue
        if min(al // a for mx, my, al, ga, a in combo) > s / 2:
            continue
        # (Ly') digit 0 of y^2 and of y^3 can differ: some multiple y of My has y^2 (y - 1) != 0 mod b
        if not any(y * y * (y - 1) % b for y in range(0, My * b, My)):
            continue
        nx = (U - 1) // Mx - (U // b - 1) // Mx
        ny = (B - 1) // My + 1
        out.append((min(nx, ny), nx, ny, Mx, My))
    out.sort(reverse=True)
    return out


def Dx(b, x):
    s = root_len(b) // 2
    return forced(b, x, 0)[2 * s:]


def Ey(b, y):
    s = root_len(b) // 2
    L = root_len(b)
    return forced(b, b ** (L - s - 1), y)[:2 * s]


def scan(b0, b1, cap):
    for b in range(b0, b1 + 1):
        if b % 5 == 1 or b % 4 == 3:
            continue  # A_b empty (W3/C4-REFUTE.md section 2)
        L, s, e, B, U = params(b)
        if s < 1:
            continue
        best = choices(b)[:3]
        print(f"b={b} factors={factor(b)} s={s} e={e} best (min, |Xfam|, |Yfam|, Mx, My): {best}", flush=True)


def rect(b, cap, Mx=None, My=None):
    L, s, e, B, U = params(b)
    m = b - 1
    if Mx is None:
        # best choice with both counts <= cap
        for mn, nx, ny, mx, my in choices(b):
            if nx <= cap and ny <= cap and mn >= 1:
                Mx, My = mx, my
                break
    print(f"b={b} s={s} e={e} Mx={Mx} My={My}", flush=True)
    xs = [x for x in range(((U // b) + Mx - 1) // Mx * Mx, U, Mx)]
    ys = [y for y in range(0, B, My)]
    print(f"  family sizes |X|={len(xs)} |Y|={len(ys)}", flush=True)
    # Lemma S on all pairs (sampled if large)
    pairs = [(x, y) for x in xs for y in ys]
    if len(pairs) > 20000:
        random.seed(1)
        pairs = random.sample(pairs, 20000)
    badS = sum(1 for x, y in pairs if window(b, x, y) != window(b, 0, y))
    print(f"  Lemma S checked on {len(pairs)} pairs: window(x,y) != window(0,y) in {badS}", flush=True)
    ax = [x for x in xs if len(set(Dx(b, x))) == len(Dx(b, x))]
    ay = []
    for y in ys:
        E = Ey(b, y)
        if len(set(E)) == len(E) and not (set(window(b, 0, y)) & set(E)):
            ay.append(y)
    print(f"  alive x: {len(ax)}; y alive with window avoiding E(y): {len(ay)}", flush=True)
    # n_lo, n_hi via bisection
    def lensum(n):
        return len(str(n)) * 0 + plen(b, n * n) + plen(b, n ** 3)
    def first_ge(t):
        lo, hi = 0, b ** L
        while lo < hi:
            mid = (lo + hi) // 2
            if lensum(mid) >= t:
                hi = mid
            else:
                lo = mid + 1
        return lo
    nlo, nhi = first_ge(b), first_ge(b + 1)
    okres = {r for r in range(m) if (r * r + r ** 3) % m == (b * (b - 1) // 2) % m}
    # graph of true JoinPasses on alive entries
    Dm = {x: set(Dx(b, x)) for x in ax}
    Sm = {y: set(Ey(b, y)) | set(window(b, 0, y)) for y in ay}
    edges = {}
    for x in ax:
        for y in ay:
            n = x * B + y
            ok = nlo <= n < nhi and ((x + y) % m) in okres and not (Dm[x] & Sm[y])
            if ok:
                edges.setdefault(y, set()).add(x)
    nE = sum(len(v) for v in edges.values())
    print(f"  passing pairs in the family: {nE}", flush=True)
    # spot check against pinned passes
    random.seed(2)
    allp = [(x, y) for x in ax for y in ay]
    smp = random.sample(allp, min(5000, len(allp))) if allp else []
    mism = sum(1 for x, y in smp if passes(b, x, y) != (x in edges.get(y, ())))
    print(f"  pinned JoinPasses vs product rule on {len(smp)} sampled pairs: {mism} mismatches", flush=True)
    # exact frontier by closure (Y side)
    closed = set()
    for y, nb in edges.items():
        nb = frozenset(nb)
        new = {nb}
        for C in closed:
            I = C & nb
            if I:
                new.add(I)
        closed |= new
        if len(closed) > 200000:
            print("  closure too large; stopping exact search", flush=True)
            break
    F = {}
    bestrect = {}
    for C in closed:
        ext = [y for y, nb in edges.items() if C <= nb]
        k = len(ext)
        for kk in range(1, k + 1):
            if F.get(kk, 0) < len(C):
                F[kk] = len(C)
                bestrect[kk] = (sorted(C), sorted(ext)[:kk])
    fr = [F[k] for k in sorted(F)]
    mm = max([min(k + 1, f) for k, f in enumerate(fr)], default=0)
    print(f"  family frontier (|Y|=k: max |X|): {' '.join(f'{k + 1}:{f}' for k, f in enumerate(fr))}")
    print(f"  max min(|X|,|Y|) inside the family: {mm}")
    if mm:
        k = max(range(1, len(fr) + 1), key=lambda k: min(k, fr[k - 1]))
        X, Y = bestrect[k]
        X = X[:max(k, len(X))]
        ver = all(passes(b, x, y) for x in X for y in Y)
        print(f"  witness {len(X)} x {len(Y)}: X={X} Y={Y} pinned check: {ver}")


def plen(b, x):
    k = 0
    while x:
        x //= b
        k += 1
    return k


if __name__ == '__main__':
    if sys.argv[1] == 'scan':
        scan(int(sys.argv[2]), int(sys.argv[3]), 0)
    else:
        b = int(sys.argv[2])
        cap = int(sys.argv[3]) if len(sys.argv) > 3 else 20000
        if len(sys.argv) > 5:
            rect(b, cap, int(sys.argv[4]), int(sys.argv[5]))
        else:
            rect(b, cap)
