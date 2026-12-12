#!/usr/bin/env python3
"""PUSH24/V probe, part 2 (python3 -I probe2.py BASE L CLASSINDEX).

For one length class (roots with L digits, class index 0..3) of base b:
 (1) the lattice points near the centre that the naive model expects >= 20 times but that are not attained:
     listed with their naive expectation and their distance from the mean in standard deviations;
 (2) the characteristic function chi(theta) = sum_n e(theta . N(n)) / #roots at
       - theta = 0 and the dual points J*(c/(b-1))_c  (must be 1 in modulus on a residue class: exact symmetry),
       - the "digit-sum of a sub-base" points (b = q^r: theta_c = s_q(c)/q),
       - 20 random theta, against the model value |mu_theta|^w, mu = (1/b) sum_c e(theta_c);
 (3) the smoothed count of Theorem V at toy scale: #{n : sum_c (N_c - w/b)^2 <= Delta^2} against the model.
Exact enumeration; floats only in (2), (3) and the model values.
"""
import sys, math, cmath, random, time
from math import lgamma, exp, log

SH = 16


def iroot_ceil(x, r):
    n = int(round(x ** (1.0 / r)))
    while n ** r >= x:
        n -= 1
    while n ** r < x:
        n += 1
    return n


def make_table(b, t):
    T = [0] * (b ** t)
    for x in range(b ** t):
        if x < b:
            T[x] = (1 << (SH * x)) + (t - 1)
        else:
            T[x] = T[x // b] - 1 + (1 << (SH * (x % b)))
    return T


def unpack(acc, b):
    return tuple((acc >> (SH * c)) & ((1 << SH) - 1) for c in range(b))


def classes(b, L):
    c1 = iroot_ceil(b ** (3 * L - 2), 3)
    c2 = iroot_ceil(b ** (2 * L - 1), 2)
    c3 = iroot_ceil(b ** (3 * L - 1), 3)
    lo, hi = b ** (L - 1), b ** L
    return [(lo, c1, 2 * L - 1, 3 * L - 2), (c1, c2, 2 * L - 1, 3 * L - 1),
            (c2, c3, 2 * L, 3 * L - 1), (c3, hi, 2 * L, 3 * L)]


def digsum(c, q):
    s = 0
    while c:
        s += c % q
        c //= q
    return s


def main():
    b = int(sys.argv[1]); L = int(sys.argv[2]); ci = int(sys.argv[3])
    t0 = time.time()
    t = 1
    while b ** (t + 1) <= 70000:
        t += 1
    B = b ** t
    T = make_table(b, t)
    lo, hi, w2, w3 = classes(b, L)[ci]
    w = w2 + w3
    nroots = hi - lo
    c2 = -(-w2 // t); c3 = -(-w3 // t)
    padz = c2 * t - w2 + c3 * t - w3
    hist = {}
    for n in range(lo, hi):
        x = n * n; y = x * n
        acc = -padz
        for _ in range(c2):
            acc += T[x % B]; x //= B
        for _ in range(c3):
            acc += T[y % B]; y //= B
        hist[acc] = hist.get(acc, 0) + 1
    vecs = [(unpack(a, b), c) for a, c in hist.items()]
    print(f"# base {b} L={L} class {ci}: roots [{lo},{hi}) = {nroots}, w2={w2} w3={w3} w={w}, distinct vectors {len(vecs)}"
          f" ({time.time()-t0:.1f} s)")
    # empirical mean and standard deviation per digit
    mean = [sum(v[c] * cnt for v, cnt in vecs) / nroots for c in range(b)]
    sd = [math.sqrt(sum((v[c] - mean[c]) ** 2 * cnt for v, cnt in vecs) / nroots) for c in range(b)]
    print("# empirical mean per digit:", " ".join(f"{m:.3f}" for m in mean), "| w/b =", f"{w/b:.3f}")
    print("# empirical sd per digit:  ", " ".join(f"{s:.3f}" for s in sd),
          "| multinomial sd =", f"{math.sqrt(w*(b-1))/b:.3f}")
    # (1) missing lattice points
    per = [0] * (b - 1)
    for r in range(b - 1):
        cnt = (hi - 1 - r) // (b - 1) - (lo - 1 - r) // (b - 1)
        per[(r * r + r ** 3) % (b - 1)] += cnt
    lf = [lgamma(i + 1) for i in range(400)]
    lw = lf[w] - w * log(b)
    rad = 1
    while (2 * rad + 3) ** (b - 1) <= 150000:
        rad += 1
    cen = [w // b] * b
    hv = {v: c for v, c in vecs}
    missing = []
    checked = 0

    def rec(i, v, tot):
        nonlocal checked
        if i == b - 1:
            last = w - tot
            if last < 0:
                return
            vv = tuple(v + [last])
            r = sum(c * x for c, x in enumerate(vv)) % (b - 1)
            if per[r] == 0:
                return
            e = per[r] * (b - 1) * exp(lw - sum(lf[x] for x in vv))
            if e >= 20:
                checked += 1
                if vv not in hv:
                    missing.append((vv, e))
            return
        for d in range(-rad, rad + 1):
            x = cen[i] + d
            if x >= 0:
                rec(i + 1, v + [x], tot + x)
    rec(0, [], 0)
    print(f"# (1) lattice points with naive E >= 20 in the box of radius {rad}: checked {checked}, not attained {len(missing)}")
    for vv, e in missing:
        z = [(vv[c] - mean[c]) / sd[c] for c in range(b)]
        print("#     missing", vv, f"naive E={e:.1f}", "z-scores (empirical):", " ".join(f"{x:+.1f}" for x in z))
    # (2) characteristic function
    def chi(theta):
        s = 0j
        for v, cnt in vecs:
            s += cnt * cmath.exp(2j * math.pi * sum(theta[c] * v[c] for c in range(b)))
        return s / nroots

    def mu(theta):
        return sum(cmath.exp(2j * math.pi * x) for x in theta) / b
    print("# (2) |chi(theta)| against |mu_theta|^w")
    for J in range(b - 1):
        th = [J * c / (b - 1) for c in range(b)]
        # on the residue class n^2+n^3 = t the value is e(Jt/(b-1)); over the whole class: the average of these
        exact = sum(per[r] * cmath.exp(2j * math.pi * J * r / (b - 1)) for r in range(b - 1)) / nroots
        print(f"#     dual point J={J}: |chi|={abs(chi(th)):.6f}  predicted by the congruence {abs(exact):.6f}"
              f"  |mu|^w={abs(mu(th))**w:.2e}")
    for q in range(2, b):
        r = 1; x = q
        while x < b:
            x *= q; r += 1
        if x == b:
            th = [digsum(c, q) / q for c in range(b)]
            print(f"#     sub-base q={q} (b=q^{r}), theta_c = s_q(c)/q: |chi|={abs(chi(th)):.6f}  |mu|^w={abs(mu(th))**w:.2e}"
                  f"  1/sqrt(roots)={1/math.sqrt(nroots):.2e}")
    random.seed(12345)
    worst = 0.0
    for i in range(20):
        th = [random.random() for _ in range(b)]
        a = abs(chi(th)); m = abs(mu(th)) ** w
        worst = max(worst, a)
        if i < 5:
            print(f"#     random theta #{i}: |chi|={a:.6f}  |mu|^w={m:.2e}")
    print(f"#     largest |chi| over 20 random theta: {worst:.6f}   (1/sqrt(roots) = {1/math.sqrt(nroots):.2e})")
    # (3) the ball count against the multinomial model
    if w % b == 0:
        k = w // b
        print("# (3) #{n : sum_c (N_c - k)^2 <= Delta^2} against roots * P(multinomial in the ball)")
        from itertools import product
        for D2 in (0, 2, 4, 6, 10, 16, 24):
            obs = sum(cnt for v, cnt in vecs if sum((x - k) ** 2 for x in v) <= D2)
            R = int(math.isqrt(D2))
            mod = 0.0
            for u in product(range(-R, R + 1), repeat=b - 1):
                last = -sum(u)
                if sum(x * x for x in u) + last * last <= D2:
                    vv = [k + x for x in u] + [k + last]
                    if min(vv) >= 0:
                        mod += exp(lw - sum(lf[x] for x in vv))
            print(f"#     Delta^2={D2}: observed {obs}, model {nroots*mod:.1f}, ratio {obs/(nroots*mod):.3f}")
    print(f"# done in {time.time()-t0:.1f} s")


if __name__ == "__main__":
    main()
