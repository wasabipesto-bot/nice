"""Sanity check of Lemma JT (W2/P4T-TOP-BAND.md §3): for n uniform in I_b (b = 1002, 1003), a label set J of q
labels, and two positions p1, p2 with top-distances d1 and d2 = d1 + D, compare Pr(digit_p1 in J and digit_p2 in J)
with (q/b)^2 (the lemma's main term) and with the product of the two empirical marginals.  Sampled, Python ints.
A test of the statement's main term at small separations, not of its proof."""
import random, math
random.seed(20261223)

def icbrt(x):
    r = int(round(x ** (1 / 3))) if x < 2 ** 1000 else 1 << ((x.bit_length() + 2) // 3)
    while True:
        y = (2 * r + x // (r * r)) // 3
        if y >= r: break
        r = y
    while r ** 3 > x: r -= 1
    while (r + 1) ** 3 <= x: r += 1
    return r

def croot(x, e):
    r = math.isqrt(x) if e == 2 else icbrt(x)
    return r if r ** e == x else r + 1

def interval(b):
    L = (b + 3) // 5; tau = (b + 3) % 5; P = b ** (L - 1)
    pts = [P, croot(b ** (3 * L - 2), 3), croot(b ** (2 * L - 1), 2), croot(b ** (3 * L - 1), 3), b ** L]
    return pts[tau], pts[tau + 1]

N = 200000
for b in [1002, 1003]:
    A, B = interval(b)
    l2 = len(str(0)) and None
    def ln(x):
        k = 0
        while x >= b ** (k + 1): k += 1
        return k + 1
    l = {2: ln(A * A), 3: ln(A ** 3)}
    q = 100; J = set(random.sample(range(b), q))
    pairs = []
    for (e1, e2) in [(2, 2), (2, 3), (3, 2), (3, 3)]:
        for d1 in (2, 3):
            for D in (1, 2, 3):
                pairs.append((e1, d1, e2, d1 + D))
    pw = {}
    for (e1, d1, e2, d2) in pairs:
        for (e, d) in ((e1, d1), (e2, d2)): pw[(e, d)] = b ** (l[e] - d)
    cnt1 = {k: 0 for k in pw}; cnt2 = {p: 0 for p in pairs}
    for _ in range(N):
        n = random.randrange(A, B)
        pe = {2: n * n, 3: n * n * n}
        hit = {k: ((pe[k[0]] // pw[k]) % b) in J for k in pw}
        for k in pw: cnt1[k] += hit[k]
        for p in pairs:
            if hit[(p[0], p[1])] and hit[(p[2], p[3])]: cnt2[p] += 1
    print(f"b={b} q={q} N={N} (q/b)^2={(q/b)**2:.3e}")
    for p in pairs:
        m1 = cnt1[(p[0], p[1])] / N; m2 = cnt1[(p[2], p[3])] / N; j = cnt2[p] / N
        print(f"  p1=(e{p[0]},d{p[1]}) p2=(e{p[2]},d{p[3]}) D={p[3]-p[1]}: joint/(q/b)^2={j/(q/b)**2:.3f} "
              f"joint/(m1*m2)={j/(m1*m2) if m1*m2 else float('nan'):.3f} m1*b/q={m1*b/q:.3f} m2*b/q={m2*b/q:.3f} events={cnt2[p]}")
