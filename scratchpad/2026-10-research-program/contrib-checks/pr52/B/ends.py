#!/usr/bin/env python3
"""Referee B, PR 52: end digits from my own derivation, checked against real big-integer n^2, n^3.
Usage: ends.py check J NTRIALS   -- formula vs real words
       ends.py ends J            -- J(c), K(a) for every digit, prints summary (small j only)
"""
import sys, random

def low_digits(x, m, e, count):
    """first `count` b-adic digits of x^2/m^2 (e=2) or -x^3/m^3 (e=3), via the incremental lambda form;
    positions < e by exact recursion."""
    b = m + 1
    M = m ** e
    A = x * x if e == 2 else -x ** 3
    out = []
    # exact recursion: y = A/M; t_0 = -A ... use direct: digit = A * M^{-1} mod b, A <- (A - d*M)/b
    num = A
    inv = pow(M, -1, b)
    for k in range(min(e, count)):
        d = (num * inv) % b
        out.append(d)
        num = (num - d * M) // b
    binv = pow(b, -1, M)
    lam = (-A * pow(binv, e + 1, M)) % M  # lambda_K for K = e+1  (position e)
    for K in range(e + 1, count + 1):
        out.append(((m + 1) * lam) // M)
        lam = (lam * binv) % M
    return out

def low_exact(x, m, e, count):
    b = m + 1; M = m ** e
    A = x * x if e == 2 else -x ** 3
    inv = pow(M, -1, b); out = []; num = A
    for k in range(count):
        d = (num * inv) % b
        out.append(d); num = (num - d * M) // b
    return out

def high_digits(x, m, e, count):
    b = m + 1; M = m ** e
    mu = x ** e % M; out = []
    for i in range(1, count + 1):
        out.append(((m + 1) * mu) // M)
        mu = (mu * b) % M
    return out

def digits(n, b):
    d = []
    while n:
        d.append(n % b); n //= b
    return d  # little-endian

def check(j, trials):
    m = 4 * 3 ** j; b = m + 1
    L = -(-b // 5)
    bad = 0; chain = 0; tested = 0
    rng = random.Random(j * 1000 + trials)
    for _ in range(trials):
        a = rng.randrange(1, m); c = rng.randrange(0, m + 1)
        if a == c: continue
        u = rng.randrange(1, L); v = L - u
        n = (a * (b ** L - b ** v) + c * (b ** v - 1)) // m
        assert digits(n, b) == [c] * v + [a] * u
        for e in (2, 3):
            p = n ** e
            dl = digits(p, b)
            # low end
            if c > 0 and v > 0:
                lo = low_digits(c, m, e, v)
                if dl[:v] != lo: bad += 1; print("LOW mismatch", j, a, c, u, v, e)
                if low_exact(c, m, e, min(v, 30)) != lo[:min(v, 30)]: bad += 1; print("LOW exact mismatch")
            # high end: window indices 1..u-2 at positions eL - i
            W = u - 2
            if W >= 1:
                hi = high_digits(a, m, e, W)
                top = e * L - 1
                real = [dl[top - i + 1] if top - i + 1 < len(dl) else 0 for i in range(1, W + 1)]
                if real != hi:
                    # allowed: a +-1 chain from the bottom through all-m or all-0 digits
                    k = max(i for i in range(W) if real[i] != hi[i])  # deepest diff index (0-based)
                    first = min(i for i in range(W) if real[i] != hi[i])
                    tail = hi[first + 1:]
                    if (all(t == m for t in tail) or all(t == 0 for t in tail)) and k == W - 1:
                        chain += 1
                    else:
                        bad += 1; print("HIGH mismatch", j, a, c, u, v, e, first, W)
            tested += 1
    print(f"j={j} m={m} L={L}: tested {tested} (word,power) pairs, bad={bad}, allowed bottom chains={chain}")

def ends(j):
    m = 4 * 3 ** j; b = m + 1; L = -(-b // 5)
    cap = L
    Jlow = {}; Khi = {}
    for x in range(1, m):
        s2 = low_digits(x, m, 2, cap); s3 = low_digits(x, m, 3, cap)
        seen = set(); K = None
        for k in range(cap):
            for d in (s2[k], s3[k]):
                if d in seen: K = k; break
                seen.add(d)
            if K is not None: break
        Jlow[x] = (K if K is not None else cap)  # v <= K (positions 0..K needed to see the repeat -> v <= K)
        h2 = high_digits(x, m, 2, cap); h3 = high_digits(x, m, 3, cap)
        seen = set(); K = None; lz2 = lz3 = True
        for i in range(cap):
            for (h, which) in ((h2, 2), (h3, 3)):
                d = h[i]
                if which == 2:
                    if lz2 and d == 0: continue
                    lz2 = False
                else:
                    if lz3 and d == 0: continue
                    lz3 = False
                if d in seen: K = i; break
                seen.add(d)
            if K is not None: break
        if K is None:
            Khi[x] = cap
        else:
            k2 = next((i for i in range(K + 1, cap) if h2[i] not in (0, m)), cap)
            k3 = next((i for i in range(K + 1, cap) if h3[i] not in (0, m)), cap)
            # 0-based index i is 1-based i+1; need u-2 >= max(k2,k3)+1  =>  u <= max(k2,k3)+2
            Khi[x] = max(k2, k3) + 2
    mj = max(Jlow.values()); mk = max(Khi.values())
    print(f"j={j} m={m} L={L} ceil(L/2)={-(-L//2)}: max J(c)={mj} at {[x for x in Jlow if Jlow[x]==mj][:5]}, "
          f"max K(a)={mk} at {[x for x in Khi if Khi[x]==mk][:5]}; sum {mj+mk} {'<' if mj+mk < L else '>='} L")
    top = sorted(Jlow.items(), key=lambda t: -t[1])[:6]
    toph = sorted(Khi.items(), key=lambda t: -t[1])[:6]
    print("  top J:", top); print("  top K:", toph)
    return Jlow, Khi

if __name__ == "__main__":
    if sys.argv[1] == "check":
        check(int(sys.argv[2]), int(sys.argv[3]))
    else:
        ends(int(sys.argv[2]))
