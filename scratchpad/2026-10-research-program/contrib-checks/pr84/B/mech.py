# PR 84 referee B: the proof's own construction, implemented from my reading of NOTES.md §1-§3, exact arithmetic,
# and its conclusion verified by digits computed from the definitions.
# For each (h, N, a, Z, eps): identities of §1, selection lemma of §2 (both cases), sweep of §3 (first hit in the
# shortened piece), Lemma A conditions (i), (ii), address in [7, m/10 - 7], window, |k| <= K*, and finally
# cube digit D(k) == square digit at the address (both computed by modular powers from the definitions).
# Usage: python3 -I mech.py MODE ...   (one process)
import sys, random
from fractions import Fraction as Fr
from math import gcd, isqrt

def C2(k): return k * (k - 1) // 2
def frac(q): return q - (q.numerator // q.denominator)

class Fail(Exception): pass

def run_end(h, N, a, Z, eps, below=False):
    m = h * N; b = m + 1; W = h * h; x = Z + a * N; X = x ** 3; E = -(-m // 10)
    if gcd(x, m) != 1: return None
    c = (2 * Z * a + a * a * N) % h; Bq = (2 * Z * a + a * a * N - c) // h; s = 1 + c * N
    if x * x != Bq * m + s or not (0 < s < m): raise Fail("x^2 form")
    psi = 3 * Z * a * a + a ** 3 * N; e = 3 * a + N * psi
    if X != Z + N * e: raise Fail("X form")
    u = (-c * pow(s % h, -1, h)) % h
    if u % 2: u += h
    if u % 2: raise Fail("u not even")
    R = 1 + u * N
    if (R * s) % m != 1 % m: raise Fail("R")
    if (u * X - (a - e)) % h: raise Fail("(1)")
    P = psi - eps * c * h
    Psi = lambda k: P + h * e * k
    tau = lambda k: Fr(Psi(k) % W, W)
    J0 = lambda k: X * C2(k) - eps * Bq + Psi(k) // W
    A = lambda k, i: frac(Fr(eps * (c * h + a * a), W) - Fr(u * (J0(k) + i), h))
    sig = lambda k: Fr(Z * k * h + 3 * a - eps * h, h * m) + Fr(Z, m * m)
    F = lambda k: X * (Fr(C2(k)) + Fr(k, m) + Fr(1, m * m))
    for k in (0, 1, -1, 7, -13):  # expansion identity
        if F(k) - Fr(eps * x * x, m) != J0(k) + tau(k) + sig(k): raise Fail("expansion")
    tenth = Fr(1, 10)
    if (e * u) % h:
        case = "orbit"; L = 1 - tau(0)
        if L >= Fr(1, 2): i, al, be = 0, Fr(0), L
        else: i, al, be = 1, L, Fr(1)
        best = None
        for n in range(h):
            p = frac(A(h * n, i) + Fr(1, 20))
            if al <= p <= be:
                lo, hi = max(al, p - Fr(1, 20)), min(be, p + Fr(1, 20))
                best = (n, lo, hi); break
        if best is None: raise Fail("orbit: no midpoint on the side")
        ksel = h * best[0]; plo, phi = best[1], best[2]
        if not all(A(ksel, i) <= q <= A(ksel, i) + tenth or A(ksel, i) <= q + 1 <= A(ksel, i) + tenth for q in (plo, phi)): raise Fail("piece not in arc")
    else:
        case = "shared"; v = e * u // h
        k = ((1 - X * C2(u) - v) * pow(a, -1, h)) % h
        if tau(k + u) != tau(k): raise Fail("cuts differ")
        if A(k + u, 0) != A(k, 1): raise Fail("A0(k+u) != A1(k)")
        L = 1 - tau(k); st = A(k, 1); en = st + tenth
        pts = sorted(set([st, en] + [q for q in (Fr(1), L, Fr(1) + L, Fr(2)) if st < q < en]))
        pieces = []
        for lo, hi in zip(pts, pts[1:]):
            mid = (lo + hi) / 2; off = 1 if mid >= 1 else 0
            lo2, hi2 = lo - off, hi - off
            side = 0 if hi2 <= L else 1
            pieces.append((hi2 - lo2, lo2, hi2, side))
        pieces.sort(reverse=True); ln, plo, phi, i = pieces[0]
        if not (phi <= L or plo >= L): raise Fail("piece straddles cut")
        ksel = k + u if i == 0 else k
        if A(ksel, i) != st: raise Fail("start mismatch")
    if phi - plo < Fr(1, 30): raise Fail("piece < 1/30")
    # sweep
    k0 = ((ksel - 2) % W) + 2 if eps == 1 else -(((-ksel - 1) % W) + 1)
    if tau(k0) != tau(ksel) or A(k0, i) != A(ksel, i): raise Fail("periodicity")
    r2 = isqrt(2 * m); sq2m_hi = r2 + 1  # sqrt(2m) < r2 + 1
    Kst_hi = sq2m_hi + 3 * W + 1
    q = -(-r2 // W)
    while (q * W) ** 2 < 2 * m: q += 1
    while q > 0 and ((q - 1) * W) ** 2 >= 2 * m: q -= 1
    n = q + 1  # ceil(sqrt(2m)/W) + 1
    sh = Fr(Kst_hi + 12, m)
    lo, hi = plo + sh, phi - sh
    if lo > hi: raise Fail("shortened piece empty")
    m3 = m ** 3
    hit = None
    for lam in range(n + 1):
        kk = k0 + eps * W * lam
        zp = Fr((X * (C2(kk) * m * m + kk * m + 1) + eps * s * m * m) % m3, m3)
        if lo <= zp <= hi: hit = (lam, kk, zp); break
    if hit is None: raise Fail("no hit in sweep")
    lam, kk, zp = hit
    Kst = (2 * m) ** 0.5 + 3 * W + 1
    if abs(kk) > Kst: raise Fail("|k| > K*")
    t = tau(kk) - i + sig(kk); j = J0(kk) + i
    if F(kk) - Fr(eps * x * x, m) != j + t: raise Fail("lift")
    if not (0 <= zp + t < 1): raise Fail("Lemma A (i)")
    if not (Fr(1, b) <= zp < 1 - Fr(1, b)): raise Fail("Lemma A (ii)")
    rho = (R * j) % m
    if not (7 <= rho <= Fr(m, 10) - 7): raise Fail("address")
    if eps == 1:
        if not (2 <= kk <= E - 5 and 1 <= rho <= E - 4): raise Fail("window high")
        D = (b * (X * pow(b, kk, m3) % m3)) // m3                       # digit kk+1 of (x/m)^3
        y = (b * (x * x * pow(b, rho, m * m) % (m * m))) // (m * m)      # digit rho+1 of (x/m)^2
    else:
        if not (-E <= kk <= -1 and 3 <= rho <= E - 2): raise Fail("window low")
        pos = -kk - 1
        D = (b * (X * pow(b, -(pos + 1), m3) % m3)) // m3               # b-adic digit pos of -x^3/m^3
        pp = m * m - x * x; kap = rho - 1
        y = (b * (pp * pow(b, -(kap + 1), m * m) % (m * m))) // (m * m) # b-adic digit kap of -(m^2-x^2)/m^2
        run, rr = 0, pp * pow(b, -1, m * m) % (m * m)
        while (b * rr) // (m * m) == m: run += 1; rr = rr * pow(b, -1, m * m) % (m * m)
        if kap < run: y = 0
        elif kap == run: y += 1                                          # x^2/m^2 = 1 + (-(m^2-x^2)/m^2)
    if D != y: raise Fail("NO DIGIT COLLISION")
    return (case, i, lam, n, abs(kk) / Kst, phi - plo)

def units(h, N):
    for a in range(1, h):
        if gcd(a, h) != 1: continue
        for Z in (1, -1):
            if gcd(Z + a * N, h * N) == 1: yield a, Z

def bound(h): return 2048 * (h * h + 2) ** 2

def base(h, N, stats, fails, tag):
    for a, Z in units(h, N):
        for eps in (1, -1):
            try:
                r = run_end(h, N, a, Z, eps)
                stats["ok"] += 1; stats[r[0]] += 1; stats["i1"] += r[1]
                stats["maxratio"] = max(stats["maxratio"], r[4]); stats["minpiece"] = min(stats["minpiece"], r[5])
            except Fail as ex:
                stats["fail"] += 1; fails.append((tag, h, N, h * N, a, Z, eps, str(ex)))

def newstats(): return {"ok": 0, "fail": 0, "orbit": 0, "shared": 0, "i1": 0, "maxratio": 0.0, "minpiece": Fr(1)}

if __name__ == "__main__":
    mode = sys.argv[1]; random.seed(84)
    if mode == "above":
        h0, h1 = int(sys.argv[2]), int(sys.argv[3])
        for h in range(h0, h1 + 1):
            st = newstats(); fl = []; N0 = -(-bound(h) // h); h3 = h ** 3
            Ns = list(range(N0, N0 + 48))
            if h3 <= 1728: Ns += [N0 + r for r in range(h3)]        # every N mod h^3 just above the bound
            else: Ns += [N0 + random.randrange(h3) for _ in range(600)]
            Ns += [N0 + random.randrange(5 * N0) for _ in range(40)]
            Ns += [10 ** 10 // h + random.randrange(10 ** 6) for _ in range(5)] + [10 ** 12 // h + random.randrange(10 ** 6) for _ in range(2)]
            for N in Ns: base(h, N, st, fl, "above")
            print(f"above h={h} bound={bound(h)} ok={st['ok']} fail={st['fail']} orbit={st['orbit']} shared={st['shared']} i1={st['i1']} max|k|/K*={st['maxratio']:.4f} minpiece={float(st['minpiece']):.4f}", flush=True)
            for f in fl[:10]: print("  FAIL", f, flush=True)
    elif mode == "below":
        h0, h1 = int(sys.argv[2]), int(sys.argv[3])
        for h in range(h0, h1 + 1):
            N0 = -(-bound(h) // h); largest_fail = None; first_reason = None; nf = 0; nok = 0
            grid = sorted(set(max(2, int(N0 * 10 ** (-3.0 * i / 300))) for i in range(301)), reverse=True)
            for N in grid + list(range(N0 - 1, max(1, N0 - 300), -1)):
                st = newstats(); fl = []; base(h, N, st, fl, "below"); nok += st["ok"]
                if fl:
                    nf += len(fl)
                    if largest_fail is None or h * N > largest_fail[0]: largest_fail = (h * N, fl[0])
            print(f"below h={h} bound={bound(h)} ok={nok} fail={nf} largest failing m={largest_fail[0] if largest_fail else None} ratio={largest_fail[0] / bound(h) if largest_fail else 0:.4f} first={largest_fail[1] if largest_fail else None}", flush=True)
