# Referee A, XII-14: independent test of Lemma W on exact cube digits.
# D(k) = floor(b * {F(k)/m}), F(k)/m = (X*C(k,2)*m^2 + X*k*m + X)/m^3, computed with integers.
# Also checks D against direct b-adic digits (long division) for a few bases.
import sys, random

def isprime(n):
    if n < 2: return False
    i = 2
    while i * i <= n:
        if n % i == 0: return False
        i += 1
    return True

def Dfun(X, m, b, k):
    m3 = m ** 3
    N = (X * (k * (k - 1) // 2) * m * m + X * k * m + X) % m3
    return (b * N) // m3

def check_digits(m, xs):
    # high digits j>=1 of (x/m)^3 by long division; low digits j>=0 of -x^3/m^3 b-adic
    b = m + 1; m3 = m ** 3; bad = 0
    for x in xs:
        X = x ** 3
        r = X % m3
        for j in range(1, 30):
            r *= b; dig = r // m3; r %= m3
            if dig != Dfun(X, m, b, j - 1): bad += 1
        # b-adic of -X/m^3: N = -X mod b^n ... digit j: use inverse of m^3 mod b^(n)
        n = 30; bn = b ** n
        val = (-X * pow(m3, -1, bn)) % bn
        for j in range(n):
            dig = val % b; val //= b
            if dig != Dfun(X, m, b, -j - 1): bad += 1
    return bad

def wall_test(d, P, qmax, krange_mult=2, force=None, nohyp=False):
    """For every digit x and q<=qmax with centred tau satisfying the hypotheses, test both pairs at
    every wall point k1 in [-krange_mult*P, krange_mult*P]. Returns (classes, wallpts, neither, second_only)."""
    m = d * P; b = m + 1
    classes = wp = neither = second = 0
    xs = range(1, m) if force is None else force
    for x in xs:
        X = x ** 3
        for q in range(1, qmax + 1):
            if q * d < 4 and not nohyp: continue
            tau = (q * X) % m
            if tau > m // 2: tau -= m
            if tau == 0: continue
            if 6 * abs(tau) * q * d * d > m and not nohyp: continue
            if tau % P == 0: continue
            zeta = (q * X - tau) // m
            assert q * X == m * zeta + tau
            classes += 1
            # wall class: 2 tau k == -2 zeta - tau(2qd-1) mod P
            rhs = (-2 * zeta - tau * (2 * q * d - 1)) % P
            k0 = (rhs * pow(2 * tau, -1, P)) % P
            assert (tau * (2 * k0 + 2 * q * d - 1) + 2 * zeta) % P == 0
            s = q * d
            k1 = k0 - krange_mult * P
            while k1 <= krange_mult * P:
                wp += 1
                c1 = Dfun(X, m, b, k1) == Dfun(X, m, b, k1 + 2 * s)
                c2 = Dfun(X, m, b, k1 - s) == Dfun(X, m, b, k1 + 3 * s)
                if not c1 and not c2:
                    neither += 1
                    if not nohyp: print("FAIL", d, P, x, q, tau, k1, flush=True)
                if c2 and not c1: second += 1
                k1 += P
    return classes, wp, neither, second

if __name__ == "__main__":
    mode = sys.argv[1]
    if mode == "digits":
        tot = 0
        for (d, P) in [(11, 101), (12, 97), (9, 103), (25, 41), (16, 67), (27, 37), (2, 211)]:
            m = d * P
            xs = random.Random(m).sample(range(1, m), 40) + [1, m - 1, m - 2, P, d]
            bad = check_digits(m, xs); tot += bad
            print("digits", d, P, "bad", bad)
        print("total bad", tot)
    elif mode == "wall":
        d, P, qmax = int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])
        assert isprime(P) and P % 2 == 1
        print(d, P, qmax, wall_test(d, P, qmax))

def nextprime(n):
    n = max(n, 3)
    if n % 2 == 0: n += 1
    while not isprime(n): n += 2
    return n

def longest_run(X, m, b, lo, hi):
    last = {}; best = 0; start = lo
    for k in range(lo, hi):
        v = Dfun(X, m, b, k)
        if v in last and last[v] >= start: start = last[v] + 1
        last[v] = k
        best = max(best, k - start + 1)
    return best

def edge(dlist, qlist, taus, control=1):
    """control=1: P = least odd prime >= 6|tau|qd (hypothesis just holds);
    control=c>1: P = least odd prime >= 6|tau|qd/c (hypothesis violated by ~c)."""
    tot = [0, 0, 0, 0, 0]; runbad = 0
    for d in dlist:
        for q in qlist:
            for tau in taus:
                P = nextprime(-(-6 * abs(tau) * q * d // control))
                m = d * P; b = m + 1
                if control == 1: assert 6 * abs(tau) * q * d * d <= m
                xs = [x for x in range(1, m) if (q * pow(x, 3, m) - tau) % m == 0]
                if not xs: continue
                c, wp, nei, sec = wall_test(d, P, q, 3, force=xs, nohyp=(control != 1)) if (q * d >= 4 or control != 1) else (0, 0, 0, 0)
                # wall_test loops q'<=q; it counts any admissible class; fine
                tot[0] += len(xs); tot[1] += c; tot[2] += wp; tot[3] += nei; tot[4] += sec
                if control == 1 and q * d >= 4:
                    for x in xs[:3]:
                        lr = longest_run(x ** 3, m, b, -2 * P, 2 * P)
                        if lr > P + 4 * q * d - 1: runbad += 1; print("RUN>bound", d, q, tau, P, x, lr)
    print("edge control", control, "digits", tot[0], "classes", tot[1], "wallpts", tot[2], "neither", tot[3],
          "second-only", tot[4], "run>bound", runbad)

if __name__ == "__main__" and sys.argv[1] == "edge":
    dl = [int(v) for v in sys.argv[2].split(",")]; ql = [int(v) for v in sys.argv[3].split(",")]
    tl = [int(v) for v in sys.argv[4].split(",")]
    edge(dl, ql, tl, int(sys.argv[5]))
