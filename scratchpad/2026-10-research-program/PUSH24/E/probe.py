"""Line E probe: exact joint digit counts over the free middle x < b^T of n = H*b^m + x*b^s + a.

Usage: python3 -I probe.py b s T H a seed [njsets]
For each of several sets J of j = 5 and j = 6 positions (pairs (e, t), e in {2,3}) drawn inside the toy
"middle" (s + 2 <= t <= e*m - 3), counts #{x : digits at J = v} for every v in [0,b)^J and reports
chi2/df against the uniform count X*b^-j (a random assignment gives chi2/df ~ 1 +- sqrt(2/df)),
the largest |count - E|/E, and single-position chi2/df at positions s, s+1, s+2 of n^2 (the low-edge buffer).
"""
import sys, random

def main():
    b, s, T, H, a, seed = map(int, sys.argv[1:7])
    njs = int(sys.argv[7]) if len(sys.argv) > 7 else 3
    m = s + T
    X = b ** T
    n0 = H * b ** m + a
    bs = b ** s
    rng = random.Random(seed)
    Js = []
    for j in (5, 6):
        for _ in range(njs):
            pool = [(2, t) for t in range(s + 2, 2 * m - 2)] + [(3, t) for t in range(s + 2, 3 * m - 2)]
            if rng.random() < 0.5:  # clustered positions (adjacent), the case D3 says needs no windows
                e = rng.choice((2, 3)); t0 = rng.randrange(s + 2, e * m - 2 - j)
                J = [(e, t0 + i) for i in range(j)]
            else:
                J = sorted(rng.sample(pool, j))
            Js.append(J)
    pw = {}
    for J in Js:
        for (e, t) in J:
            pw[t] = b ** t
    for t in (s, s + 1, s + 2):
        pw[t] = b ** t
    counts = [dict() for _ in Js]
    single = {t: [0] * b for t in (s, s + 1, s + 2)}
    for x in range(X):
        n = n0 + x * bs
        n2 = n * n
        n3 = n2 * n
        for k, J in enumerate(Js):
            key = 0
            for (e, t) in J:
                key = key * b + ((n2 if e == 2 else n3) // pw[t]) % b
            c = counts[k]
            c[key] = c.get(key, 0) + 1
        for t in single:
            single[t][(n2 // pw[t]) % b] += 1
    print(f"b={b} s={s} T={T} m={m} H={H} a={a} X={X}")
    for k, J in enumerate(Js):
        j = len(J)
        cells = b ** j
        E = X / cells
        c = counts[k]
        chi2 = sum((v - E) ** 2 for v in c.values()) / E + (cells - len(c)) * E
        dev = max([abs(v - E) for v in c.values()] + ([E] if len(c) < cells else [])) / E
        print(f"  j={j} J={J} E={E:.1f} chi2/df={chi2 / (cells - 1):.3f} (sd {((2 / (cells - 1)) ** 0.5):.3f}) maxrel={dev:.3f}")
    for t, v in single.items():
        E = X / b
        chi2 = sum((u - E) ** 2 for u in v) / E
        print(f"  single (2,{t}) chi2/df={chi2 / (b - 1):.2f} min/E={min(v) / E:.3f} max/E={max(v) / E:.3f}")

main()
