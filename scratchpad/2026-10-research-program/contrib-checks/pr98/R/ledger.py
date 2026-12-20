"""PR 98 §§4-5 ledger: `line` per triple, assembly rem - off - line, and the §6 inequality.
usage: ledger.py prep      -> writes off_in_<g>-<d>.txt for off.c
       ledger.py final     -> reads off_out_<g>-<d>.txt, prints the ledger"""
import os, sys, pickle
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as F
from math import gcd
from ia import I, PI, iroot, imin, imax, upq, dn
from rows import Row, ROWS, M, Y, C, T0, a, PI2, SUF

S40 = 1 << 40
ROWDATA = pickle.load(open("rows_%s%s.pkl" % ("_".join("%d-%d" % r for r in ROWS), SUF), "rb"))
if SUF:  # same triple list as at 16,000,000; only rem, off, line recomputed
    _base = pickle.load(open("rows_%s.pkl" % "_".join("%d-%d" % r for r in ROWS), "rb"))
    for _k in ROWDATA:
        ROWDATA[_k]["caps"] = _base[_k]["caps"]


def triples(gd):
    caps = ROWDATA[gd]["caps"]
    out = []
    for (L, N), cap in sorted(caps.items()):
        for r in range(1, cap + 1):
            out.append((L, N, r))
    return out


def prep():
    for gd in ROWS:
        R = Row(*gd)
        s = R.s
        lines = ["%d %d %d %d" % (gd[1], M, (s.lo * S40).__floor__(), (s.hi * S40).__ceil__())]
        for i in range(1, 65):
            for j in range(1, 65):
                W = 2 * R.x[j] * Y / (i * i)
                lines.append("%d %d" % ((W.lo * S40).__floor__(), (W.hi * S40).__ceil__()))
        tr = triples(gd)
        lines.append(str(len(tr)))
        lines += ["%d %d %d" % t for t in tr]
        open("off_in_%d-%d%s.txt" % (gd + (SUF,)), "w").write("\n".join(lines) + "\n")
        print(gd, len(tr))


def O(t, i, g):
    t = F(t)
    return F(C) / (i + t) ** 2 * min(F(1), F(C) / (g * t * t) + F(C) / t)


def cbound(R, i, D, cache={}):
    key = (R.g, R.d, i, D)
    if key in cache:
        return cache[key]
    g, d, e = R.g, R.d, R.e
    Yi = Y / (i * i)
    sigma = 1 if D % 2 else 2
    p = F(165, 1000) if i == 1 else F(42, 1000) if i == 2 else 2 * C / (i * i)
    p0 = C / (2 * (i - F(i, M)) ** 2) if i % 2 else F(1, 10 ** 9)
    f0 = (F(668, 100) * D * sigma * e / 300) ** 2

    def fB(B):
        return (F(668, 100) * max(F(1, 75), 4 * F(B) * D / M)) ** 2

    opts = [Yi]
    tags = ["full"]
    for J in (16, 12, 8, 5):
        t = F(J, g) - F(i, 2) - F(i, M)
        if t > 0:
            B = e * D * (J + F(g * i, 2))
            opts.append(I(p / g) + fB(B) * Yi + I(2 * O(t, i, g)))
            tags.append("block%d" % J)
    h1 = (F(64, sigma) + 1) / (d * D) - F(i, M)
    if h1 > i:
        extra = (p0 / g if i % 2 else p0) if D == 1 else 0
        opts.append(f0 * Yi + I(O(h1, i, g) + O(h1 - i, i, g) + extra))
        tags.append("smallP")
    if i <= 2 and D <= 8:
        t = F(16, g) - F(i, 2) - F(i, M)
        if t > 0:
            B = e * D * (48 + F(g * i, 2))
            pp = p
            if h1 >= i:
                pp = min(p, C / (2 * h1 * h1))
            if D == 1:
                pp = max(pp, p0)
            opts.append(max(f0, fB(B)) * Yi + I(2 * O(t + F(32, g), i, g)
                                                 + (pp + 2 * C * C / (t * (i + t)) ** 2) / g))
            tags.append("three")
    best = min(range(len(opts)), key=lambda q: opts[q].hi)
    res = (opts[best], tags[best])
    cache[key] = res
    return res


def line(R, L, N, r):
    tot = I(0)
    for k in range(1, 65):
        i = k * L
        D = r // gcd(k, r)
        c, _ = cbound(R, i, D)
        tot = tot + 2 * R.xk(k * N) / iroot(I(D), 2) * c
    tot = tot + Y / (PI * (N * L * L * 64 * 64))
    return tot


def final():
    allres = []
    for gd in ROWS:
        R = Row(*gd)
        rem = ROWDATA[gd]["parts"]["rem"]
        offs = {}
        for ln in open("off_out_%d-%d%s.txt" % (gd + (SUF,))):
            L, N, r, lo, hi, arg = ln.split()
            offs[(int(L), int(N), int(r))] = (I(F(int(lo), S40 * S40), F(int(hi), S40 * S40)), int(arg))
        tr = triples(gd)
        assert set(tr) == set(offs), "off output does not match the triple list"
        rows = []
        for t in tr:
            off, arg = offs[t]
            ln_ = line(R, *t)
            mg = rem - off - ln_
            rows.append((t, off, ln_, mg, arg))
        allres.append((gd, rem, rows))
    pickle.dump(allres, open("ledger%s.pkl" % SUF, "wb"))
    return allres


def sec6():
    w_ = F(7, 100); a_ = F(499, 1000)
    Z0 = F(M, 3)
    S = iroot(I(Z0), 2) / I(T0)
    c1 = S + 2 * iroot(I(F(18, M)), 2)
    c2 = I(w_) * (I(F(M) / (600 * T0)).sq() + I(F(6) * F(204, 1000) / 64))
    main = I(w_ * a_ / 3)
    # check of the stated constant 3(1/w'+1/a')/8 and the alternative with min_{t>=1}(1-sinc t)
    k38 = F(3) * (1 / w_ + 1 / a_) / 8
    return dict(c1=c1, c2=c2, main=main, margin=main - c1 - c2, k38=k38,
                c1_with_k38=S + 2 * iroot(I(3 * k38 / M), 2))


if __name__ == "__main__":
    if sys.argv[1] == "prep":
        prep()
    elif sys.argv[1] == "final":
        res = final()
        flat = []
        for gd, rem, rows in res:
            worst = min(rows, key=lambda q: q[3].lo if q[0] != (1, 1, 1) or gd != (3, 3) else 1)
            nfail = sum(1 for q in rows if q[3].lo <= 0)
            print(gd, "n", len(rows), "rem", rem, "fails(lo<=0)", nfail,
                  "worst", worst[0], "off", worst[1], "line", worst[2], "margin", worst[3], flush=True)
            for q in rows:
                flat.append((gd,) + q)
        flat.sort(key=lambda q: q[4].lo)
        print("ten tightest:")
        for q in flat[:12]:
            print(q[0], q[1], "off", q[2], "line", q[3], "margin [%.8f, %.8f]" % (q[4].lo, q[4].hi), "u*", q[5])
        print("sec6", sec6())
