#!/usr/bin/env python3
"""Second step for the NOCERT classes of partb.py (W2/P6-TEMPLATES.md section 7c, Lemma 7, added after the referee's
pre-check).  For each NOCERT line (b r k ...) of the given files:
  - the same k members as partb.py (members(b, r, mult) with k = mult (m + 10), or the whole class), the rows
    x_i = h(n_i) - h(n_0) on labels 1..m (i = 1..k-1);
  - up to S subsets (orders: identity, then shuffles from random.Random(SEED)), exact determinants D_j (CRT, as in
    partb.py), stored; g = gcd(D_j) = c m;
  - c factored by trial division (must split completely below 10^7, else the class stays NOCERT);
  - for every prime p | c: the rank over F_p of the rows in Lambda_triv coordinates
        y_1 = (sum_d d x_d) / m,  y_d = x_d  (2 <= d <= m)
    computed by detmod select (any p < 2^24); it must be m.
Output:  CERTP b r k kind s | excl_1 ; ... ; excl_s | D_1 ... D_s | p_1:e_1:rank_1 p_2:e_2:rank_2 ...
         (c = prod p_i^e_i)    or    NOCERT2 b r k reason
Usage: partb_nocert.py SEED S OUT FILE [FILE ...]"""
import math
import os
import random
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import construct as C  # noqa: E402
import partb as PB  # noqa: E402


def factor(c):
    out, p = [], 2
    while p * p <= c and p < 10 ** 7:
        e = 0
        while c % p == 0:
            c //= p
            e += 1
        if e:
            out.append((p, e))
        p += 1 if p == 2 else 2
    if c > 1:
        if c < 10 ** 14:
            out.append((c, 1))  # c has no factor below its square root: prime
            c = 1
    return out, c


def rank_mod(Y, p):
    k, m = len(Y), len(Y[0])
    txt = f"{k} {m}\n" + "\n".join(" ".join(map(str, r)) for r in Y) + "\n" + " ".join(map(str, range(k))) + "\n"
    return int(PB.run_c(["select", str(p)], txt)[0])


def handle(b, r, k, S, rng):
    m = b - 1
    mult = 0
    for c in (1, 2, 4):
        if c * (m + 10) == k:
            mult = c
    mem, kind = PB.members(b, r, mult if mult else 1)
    if kind != "all":
        assert len(mem) == k, (len(mem), k)
    hs = [C.hist(n, b) for n in mem]
    X = []
    for h in hs[1:]:
        v = C.vsub(h, hs[0])
        X.append([v.get(d, 0) for d in range(1, m + 1)])
    k1 = len(X)
    dets, excls, g = [], [], 0
    orders = [list(range(k1))]
    for s in range(S):
        if s >= len(orders):
            o = list(range(k1))
            rng.shuffle(o)
            orders.append(o)
        Ssel = PB.select(X, orders[s])
        if len(Ssel) < m:
            return f"NOCERT2 {b} {r} {len(mem)} rank<{m}"
        D = PB.det_exact([X[i] for i in sorted(Ssel)])
        dets.append(D)
        sset = set(Ssel)
        excls.append([i + 1 for i in range(k1) if i not in sset])
        g = math.gcd(g, D)
    assert g % m == 0
    c = g // m
    fac, rest = factor(c)
    if rest != 1:
        return f"NOCERT2 {b} {r} {len(mem)} c_not_factored"
    Y = []
    for x in X:
        sd = sum((d + 1) * x[d] for d in range(m))
        assert sd % m == 0
        Y.append([sd // m] + x[1:])
    ranks = []
    for p, e in fac:
        if p >= 1 << 24:
            return f"NOCERT2 {b} {r} {len(mem)} prime_too_large_{p}"
        rk = rank_mod(Y, p)
        ranks.append((p, e, rk))
        if rk != m:
            return f"NOCERT2 {b} {r} {len(mem)} rank_mod_{p}={rk}"
    return (f"CERTP {b} {r} {len(mem)} {kind} {len(dets)} | " + " ; ".join(" ".join(map(str, e)) for e in excls)
            + " | " + " ".join(map(str, dets)) + " | " + " ".join(f"{p}:{e}:{rk}" for p, e, rk in ranks))


def main():
    seed, S, out = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3]
    rng = random.Random(seed)
    todo = []
    for fn in sys.argv[4:]:
        for ln in open(fn):
            w = ln.split()
            if w and w[0] == "NOCERT":
                todo.append((int(w[1]), int(w[2]), int(w[3])))
    t0 = time.time()
    with open(out, "w") as f:
        for b, r, k in todo:
            f.write(handle(b, r, k, S, rng) + "\n")
            f.flush()
    with open(out + ".summary", "w") as g:
        g.write(f"seed {seed} subsets {S} classes {len(todo)} wall_s {time.time() - t0:.1f}\n")


if __name__ == "__main__":
    main()
