#!/usr/bin/env python3
"""XII-15 exp2 analysis.  Reads E lines ("E b x J|K e") and pair lines, classifies every long-end digit and every base,
and tests the statements of XII15 PROOF.md section 13 as written.

usage: analyse.py OUTDIR E-sources... (each source "path:kind", kind = full40 (my bridge2 output: every end >=
ceil(3m/40) and every end-passing pair of that base), elines (XII11 file: ends >= h, 5 does not divide m), pairs3 (lines
"b a c"), brute (exp1 brute "P b a c K J"))."""
import sys, gzip, math, json
from collections import defaultdict, Counter

CL15 = {(2, 1, 8), (2, 4, 4), (3, 1, 9), (4, 1, 8), (4, 1, 16), (4, 2, 16), (5, 1, 25), (6, 1, 36), (7, 1, 49),
        (8, 1, 64), (9, 1, 27), (9, 1, 54), (9, 2, 27), (9, 2, 54), (9, 3, 27)}
CL25 = {(2, 1, 8), (2, 2, 16), (2, 4, 4), (3, 1, 9), (3, 1, 27), (4, 1, 8), (4, 1, 16), (4, 1, 24), (4, 2, 16),
        (4, 3, 24), (5, 1, 25), (6, 1, 36), (7, 1, 49), (8, 1, 64), (9, 1, 27), (9, 1, 54), (9, 1, 81), (9, 2, 27),
        (9, 2, 54), (9, 3, 27), (10, 1, 100), (11, 1, 121), (12, 1, 72), (12, 2, 72), (12, 3, 72)}

_fac = {}


def factor(n):
    if n in _fac: return _fac[n]
    f = {}; m = n; p = 2
    while p * p <= m:
        while m % p == 0: f[p] = f.get(p, 0) + 1; m //= p
        p += 1 if p == 2 else 2
    if m > 1: f[m] = f.get(m, 0) + 1
    _fac[n] = f
    return f


def isprime(n): return n > 1 and factor(n) == {n: 1}


def divisors(n):
    ds = [1]
    for p, e in factor(n).items():
        ds = [d * p ** k for d in ds for k in range(e + 1)]
    return sorted(ds)


def cuberoot_int(n):
    if n < 0: return None
    r = round(n ** (1 / 3))
    for c in (r - 1, r, r + 1):
        if c >= 0 and c ** 3 == n: return c
    return None


def is_rat_cube(num, den):
    g = math.gcd(num, den)
    return cuberoot_int(num // g) is not None and cuberoot_int(den // g) is not None


def classify(m, x, qmax=13):
    """g, d and the representation Q x^3 = g m A + tau (gcd(Q, A) = 1, tau != 0) of least 2Q + |tau|/g."""
    g = math.gcd(x * x, m); d = math.gcd(x ** 3, m); X = x ** 3; M = g * m
    best = None
    for Q in range(1, qmax + 1):
        t = Q * X % M
        if 2 * t > M: t -= M
        if t == 0: continue
        A = (Q * X - t) // M
        if math.gcd(Q, abs(A)) != 1: continue
        sc = 2 * Q + abs(t) / g
        if best is None or sc < best[0] - 1e-12:
            best = (sc, Q, t, A)
    if best is None:
        return dict(g=g, d=d, Q=0, tau=0, A=0, score=99, cube=False)
    sc, Q, t, A = best
    u = abs(t) // g if abs(t) % g == 0 else abs(t) / g
    rc = (abs(t) % g == 0) and is_rat_cube(int(u) ** 2, Q * Q * g)
    return dict(g=g, d=d, Q=Q, tau=t, A=A, score=sc, cube=rc)


def shape(m):
    f = factor(m)
    G = 1
    for p in (2, 3, 5, 7):
        G *= p ** f.get(p, 0)
    H = m // G
    hf = factor(H) if H > 1 else {}
    np_ = sum(hf.values())
    p1 = min(hf) if hf else 1
    if H == 1: sh = "smooth"
    elif np_ == 1: sh = "G*P"
    elif np_ == 2: sh = "G*P1*P2"
    else: sh = "G*H3+"
    return dict(G=G, H=H, sh=sh, p1=p1, nH=np_, Pmax=max(f))


def lawB(m, x, cls, qlist=None):
    """[W-D] corollary bound: min over D | m (q D >= 4, 6|tau| q D^2 <= m, centre congruence solvable) of
    sigma + 4 q D + 5.  qlist None: the class representation (Q, tau, zeta = g A); else every q in qlist with tau the
    centred residue of q x^3 mod m."""
    X = x ** 3
    reps = []
    if qlist is None:
        reps.append((cls['Q'], cls['tau'], cls['g'] * cls['A']))
    else:
        for q in qlist:
            t = q * X % m
            if 2 * t > m: t -= m
            if t == 0: continue
            reps.append((q, t, (q * X - t) // m))
    best = None
    for q, t, z in reps:
        for D in divisors(m):
            if q * D < 4 or 6 * abs(t) * q * D * D > m: continue
            N = m // D
            h = math.gcd(2 * t, N)
            if (t - 2 * z) % h: continue
            sig = N // h
            bd = sig + 4 * q * D + 5
            if best is None or bd < best[0]: best = (bd, q, t, D, sig)
    return best


def main():
    out = sys.argv[1]
    ends = defaultdict(dict)       # (b) -> {x: {'J': e, 'K': e}}
    full40 = set()                 # bases with complete >= 3m/40 lists and complete pair lists
    pairs = defaultdict(set)       # b -> {(a, c)}
    pair_complete = set()
    for spec in sys.argv[2:]:
        path, kind = spec.rsplit(':', 1)
        op = gzip.open if path.endswith('.gz') else open
        with op(path, 'rt') as f:
            for ln in f:
                w = ln.split()
                if not w: continue
                if kind in ('full40', 'elines') and w[0] == 'E':
                    b, x, e = int(w[1]), int(w[2]), int(w[4])
                    ends[b].setdefault(x, {})[w[3]] = e
                elif kind == 'full40' and w[0] == 'P':
                    pairs[int(w[1])].add((int(w[2]), int(w[3])))
                elif kind == 'full40' and w[0] == 'S':
                    full40.add(int(w[1])); pair_complete.add(int(w[1]))
                elif kind == 'pairs3' and len(w) == 3 and w[0].isdigit():
                    pairs[int(w[0])].add((int(w[1]), int(w[2])))
                elif kind == 'brute' and w[0] == 'P':
                    pairs[int(w[1])].add((int(w[2]), int(w[3])))
                elif kind == 'brute' and w[0] == 'S':
                    pair_complete.add(int(w[1]))
    res = []
    for b in sorted(ends):
        m = b - 1
        bar10 = -(-m // 10); bar40 = -(-3 * m // 40)
        for x, je in ends[b].items():
            e = max(je.values())
            if e < bar40: continue
            c = classify(m, x)
            key = (c['g'], c['Q'], abs(c['tau']))
            lb = lawB(m, x, c) if c['g'] >= 2 else None
            lbg = lawB(m, x, c, qlist=range(1, 13))
            la = None
            if c['g'] >= 2 and not c['cube']:
                la = (c['g'] - 2 * c['Q']) / abs(c['tau'])
            res.append(dict(b=b, m=m, x=x, J=je.get('J'), K=je.get('K'), e=e, long10=e >= bar10, cls=key, cube=c['cube'],
                            d=c['d'], A=c['A'], tau=c['tau'], score=c['score'], in15=key in CL15, in25=key in CL25,
                            lawA=la, lawB=lb[0] if lb else None, lawBD=lb[3] if lb else None,
                            lawBgen=lbg[0] if lbg else None, lawBgenqD=(lbg[1], lbg[3], lbg[2]) if lbg else None,
                            full40=b in full40, **{('s_' + k): v for k, v in shape(m).items()}))
    with open(out + '/digits.jsonl', 'w') as f:
        for r in res: f.write(json.dumps(r) + '\n')
    pr = []
    for b in sorted(pairs):
        m = b - 1
        for a, c in sorted(pairs[b]):
            ca, cc = classify(m, a), classify(m, c)
            pr.append(dict(b=b, m=m, a=a, c=c, ca=(ca['g'], ca['Q'], abs(ca['tau'])), cc=(cc['g'], cc['Q'], abs(cc['tau'])),
                           **{('s_' + k): v for k, v in shape(m).items()}))
    with open(out + '/pairs.jsonl', 'w') as f:
        for r in pr: f.write(json.dumps(r) + '\n')
    with open(out + '/bases_full40.txt', 'w') as f:
        for b in sorted(full40): f.write(f"{b}\n")
    print("digits", len(res), "pairs", len(pr), "full40 bases", len(full40))


main()
