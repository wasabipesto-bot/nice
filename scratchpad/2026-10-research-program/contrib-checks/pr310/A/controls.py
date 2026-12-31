# Referee A, pull request 310: own re-derivation of the contributed controls (written from the notes'
# description and the mathematics; times, tags, counts and every phase are exact rationals; the complex
# exponentials are evaluated at 60 significant digits by Taylor series after exact reduction mod 1, so
# each evaluation has error below 1e-55; sums of at most a few thousand terms keep the error below 1e-50).
from fractions import Fraction as Q
from decimal import Decimal as Dec, getcontext
import math, sys

getcontext().prec = 60
PI = Dec("3.14159265358979323846264338327950288419716939937510582097494459")
LIMIT = 3_000_000          # size limit: abort beyond this many exponential evaluations
count = [0]

def to_dec(q):
    return Dec(q.numerator) / Dec(q.denominator)

def wave(x):
    """e(x) = exp(2 pi i x) for an exact rational x, as a pair of Decimals."""
    count[0] += 1
    if count[0] > LIMIT:
        sys.exit("size limit")
    r = x - math.floor(x)            # exact reduction to [0, 1)
    if r > Q(1, 2):
        r -= 1                       # to (-1/2, 1/2]
    th = 2 * PI * to_dec(r)
    # Taylor series for cos and sin
    c, s = Dec(0), Dec(0)
    term = Dec(1)
    n = 0
    th2 = th * th
    # cos
    term_c = Dec(1); k = 0
    while True:
        c += term_c
        k += 2
        term_c = -term_c * th2 / (k * (k - 1))
        if abs(term_c) < Dec("1e-62"):
            break
    term_s = th; k = 1
    while True:
        s += term_s
        k += 2
        term_s = -term_s * th2 / (k * (k - 1))
        if abs(term_s) < Dec("1e-62"):
            break
    return (c, s)

def cadd(a, b): return (a[0] + b[0], a[1] + b[1])
def cmul(a, b): return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])
def cscale(a, r): return (a[0] * r, a[1] * r)
def abs2(a): return a[0] * a[0] + a[1] * a[1]
ZERO = (Dec(0), Dec(0))

def run_case(n, xi, m, h, beta, a):
    # a: dict (u, v) -> complex given as (Decimal, Decimal); beta exact rational
    D = max(max(abs(u), abs(v)) for (u, v) in a)
    q = 2 * D + 1
    w = Q(1, 4 * m)
    lo = math.ceil(n * Q(1, 2) - xi)
    hi = math.ceil(n * Q(3, 4) - xi)
    times = [(j + xi) / n for j in range(lo, hi)]
    starts = [Q(1, 2) + i * w for i in range(m)]
    tag = {}
    for t in times:
        assert Q(1, 2) <= t < Q(3, 4)
        cell = math.floor((t - Q(1, 2)) / w)
        s = starts[cell]
        assert s <= t < s + w and t - s <= w
        tag[t] = s
    counts = {s: sum(1 for t in times if tag[t] == s) for s in starts}
    assert all(counts[s] > 0 for s in starts)
    invH = Dec(1) / Dec(h)

    def A(t, x, y):
        # A(t, z) = H^-1 sum_{h<H} F(z + h beta (2t, 3t^2)), F = sum a_k e(k.z)
        tot = ZERO
        for hh in range(h):
            for (u, v), c in a.items():
                tot = cadd(tot, cmul(c, wave(u * (x + hh * beta * 2 * t) + v * (y + hh * beta * 3 * t * t))))
        return cscale(tot, invH)

    def p2(k, t):
        u, v = k
        tot = ZERO
        for hh in range(h):
            tot = cadd(tot, wave(hh * beta * (2 * u * t + 3 * v * t * t)))
        return abs2(tot) * invH * invH

    def diag(t):
        return sum((abs2(c) * p2(k, t) for k, c in a.items()), Dec(0))

    def gridmean(t):
        tot = Dec(0)
        for i in range(q):
            for j in range(q):
                tot += abs2(A(t, Q(i, q), Q(j, q)))
        return tot / Dec(q * q)

    def point(t):
        return ((11 * t * t) % 1, (11 * t * t * t) % 1)

    ds = {t: diag(t) for t in set(starts + times)}
    grid_err = max(abs(ds[t] - gridmean(t)) for t in ds)
    raw_pts = {t: abs2(A(t, *point(t))) for t in times}
    fix_pts = {t: abs2(A(tag[t], *point(t))) for t in times}
    nt = Dec(len(times))
    raw = sum(raw_pts.values(), Dec(0)) / nt
    fixed = sum(fix_pts.values(), Dec(0)) / nt
    weighted = sum((Dec(counts[s]) * ds[s] for s in starts), Dec(0)) / nt
    tagged_mean = sum((ds[tag[t]] for t in times), Dec(0)) / nt
    restored = sum((ds[t] for t in times), Dec(0)) / nt
    spectral = sum((abs2(c) * (sum((p2(k, t) for t in times), Dec(0)) / nt) for k, c in a.items()), Dec(0))
    equal = sum((ds[s] for s in starts), Dec(0)) / Dec(m)
    scale = Dec(D * h) * abs(to_dec(beta)) * to_dec(w)        # D H |beta| w
    cost = 256 * PI * scale
    pt_change = max(abs(raw_pts[t] - fix_pts[t]) for t in times)
    dg_change = max(abs(ds[t] - ds[tag[t]]) for t in times)
    ok = (pt_change <= cost + Dec("1e-45") and dg_change <= cost + Dec("1e-45")
          and abs(raw - spectral) <= abs(fixed - weighted) + 2 * cost + Dec("1e-45"))
    ratio_pt = pt_change / scale if scale > 0 else None
    ratio_dg = dg_change / scale if scale > 0 else None
    uneven = len(set(counts.values())) > 1
    edges = sum(1 for t in times if t == tag[t])
    strict = (0 < cost < 1) and abs(fixed - raw) > Dec("1e-9") and abs(restored - weighted) > Dec("1e-9")
    return dict(uneven=uneven, edges=edges, gap=abs(equal - weighted), strict=strict, ok=ok,
                grid_err=grid_err, id_err=abs(weighted - tagged_mean), sw_err=abs(spectral - restored),
                ratio_pt=ratio_pt, ratio_dg=ratio_dg, ntimes=len(times), counts=sorted(counts.values()))

def c(re, im):
    return (Dec(re), Dec(im))

A1 = {(-1, 0): c("0", "0.6"), (0, 1): c("0.4", "0"), (1, -1): c("0.6", "-0.2")}
A2 = {(-2, 2): c("0.3", "0.2"), (0, 0): c("0.25", "0"), (1, 2): c("0", "-0.7")}
configs = [(Q(52), Q(0), 3), (Q(56), Q(-1, 3), 4), (Q(64), Q(0), 4), (Q(193, 3), Q(1, 7), 5), (Q(60), Q(-2), 3)]
moves = [(1, Q("0.31")), (3, Q("0.07")), (4, Q("-0.17")), (5, Q("0.00005")), (2, Q(0))]

res = []
for (n, xi, m) in configs:
    for (h, beta) in moves:
        for a in (A1, A2):
            r = run_case(n, xi, m, h, beta, a)
            res.append(r)
            print(f"n={n} xi={xi} m={m} H={h} beta={beta} D={max(max(abs(u),abs(v)) for (u,v) in a)}"
                  f" times={r['ntimes']} counts={r['counts']} uneven={r['uneven']} edges={r['edges']}"
                  f" strict={r['strict']} ok={r['ok']} gap={float(r['gap']):.7f}"
                  f" grid_err={float(r['grid_err']):.1e} id_err={float(r['id_err']):.1e} sw_err={float(r['sw_err']):.1e}"
                  f" ratio_pt={None if r['ratio_pt'] is None else round(float(r['ratio_pt']),4)}"
                  f" ratio_dg={None if r['ratio_dg'] is None else round(float(r['ratio_dg']),4)}")
print("cases", len(res))
print("uneven", sum(r["uneven"] for r in res))
print("exact left endpoints", sum(r["edges"] for r in res))
print("strict", sum(r["strict"] for r in res))
print("all inequalities hold", all(r["ok"] for r in res))
print("max equal-weight error", f"{float(max(r['gap'] for r in res)):.10f}")
print("max equal-weight error among even cases", f"{float(max((r['gap'] for r in res if not r['uneven']), default=0)):.3e}")
print("max |grid mean - diagonal| (q = 2D+1)", f"{float(max(r['grid_err'] for r in res)):.3e}")
print("max |weighted target - tagged mean|", f"{float(max(r['id_err'] for r in res)):.3e}")
print("max |spectral - restored|", f"{float(max(r['sw_err'] for r in res)):.3e}")
rp = [r["ratio_pt"] for r in res if r["ratio_pt"] is not None]
rd = [r["ratio_dg"] for r in res if r["ratio_dg"] is not None]
print("max ratio |A|^2 change / (D H |beta| w)", f"{float(max(rp)):.6f}", "against 256 pi =", f"{float(256*PI):.6f}")
print("max ratio diagonal change / (D H |beta| w)", f"{float(max(rd)):.6f}")
print("exponential evaluations", count[0])
# the range: (1024 pi + 4) * b^(-300) at b = 500010 (gamma*i >= 100), and at b = 2
L = (1024 * PI + 4)
print("1024 pi + 4 =", f"{float(L):.6f}")
print("log10 bound at b=500010, gamma i=100:", f"{float(L.log10() - 300 * Dec(500010).log10()):.4f}")
print("log10 bound at b=2, gamma i=100:", f"{float(L.log10() - 300 * Dec(2).log10()):.4f}")
print("done")
