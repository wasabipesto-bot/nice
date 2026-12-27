"""PR 196, referee A: the iteration of NOTES section 4 with exact integers (small b, s, every d | B) and with
p-adic valuations (larger s, every valuation vector of d at one prime, sampled vectors at several primes).
Checked at every step: C = b^k divides K = dH; T = BC/gcd(BC, K^2) divides B/K; (KT)^2 >= BC; then
H <- HT, k <- min(s-e-1, floor((s+k)/2)); stop after the test at k = s-e-1.
At the end: number of tests <= q = 1 + ceil(log2 s); H_* | B/d; (d H_*)^2 >= B b^(s-e-1);
B/(d H_*) <= b^((e+1)/2).  Own program; standard library only."""
import math, random, sys
from fractions import Fraction

random.seed(196)


def factor(b):
    f, p = {}, 2
    while p * p <= b:
        while b % p == 0:
            f[p] = f.get(p, 0) + 1
            b //= p
        p += 1
    if b > 1:
        f[b] = f.get(b, 0) + 1
    return f


def q_of(s):
    return 1 + (s - 1).bit_length()          # 1 + ceil(log2 s)


def run_int(b, s, e, d):
    B = b ** s
    H, k, tests = 1, 0, 0
    while True:
        C = b ** k
        K = d * H
        assert K % C == 0, ("C | K", b, s, e, d, k)
        T = B * C // math.gcd(B * C, K * K)
        assert (B // K) % T == 0 and (K * T) ** 2 >= B * C
        tests += 1
        H *= T
        if k == s - e - 1:
            break
        k = min(s - e - 1, (s + k) // 2)
    assert (B // d) % H == 0
    assert (d * H) ** 2 >= B * b ** (s - e - 1)
    assert (B // (d * H)) ** 2 <= b ** (e + 1)
    assert tests <= q_of(s), ("steps", b, s, e, d, tests)
    return tests


def divisors(n):
    out = [1]
    for p, a in factor(n).items():
        out = [x * p ** i for x in out for i in range(a + 1)]
    return out


def run_val(fb, s, e, vd):
    """valuations: fb = {p: a}, vd = {p: v_p(d)} with 0 <= v_p(d) <= a s."""
    vH = {p: 0 for p in fb}
    k, tests = 0, 0
    while True:
        for p, a in fb.items():
            W = vd[p] + vH[p]
            assert a * k <= W, "C | K"
            vT = max(0, a * (s + k) - 2 * W)
            assert W + vT <= a * s                      # T | B/K
            assert 2 * (W + vT) >= a * (s + k)          # (KT)^2 >= BC, prime by prime
            vH[p] += vT
        tests += 1
        if k == s - e - 1:
            break
        k = min(s - e - 1, (s + k) // 2)
    for p, a in fb.items():
        assert vd[p] + vH[p] <= a * s
        assert 2 * (vd[p] + vH[p]) >= a * (2 * s - e - 1)
    assert tests <= q_of(s)
    return tests


cnt = 0
worst = {}
for b in range(2, 13):
    for s in range(2, 9):
        for e in (0, 1):
            for d in divisors(b ** s):
                t = run_int(b, s, e, d)
                cnt += 1
print(f"exact integers: b = 2..12, s = 2..8, e = 0,1, every d | B: {cnt} runs, all assertions hold")

cnt = 0
tight = 0
for b in list(range(2, 41)) + [64, 81, 210, 2310, 30030]:
    fb = factor(b)
    for s in list(range(2, 130)) + [255, 256, 257, 1000, 1023, 1024, 1025, 4096, 4097]:
        for e in (0, 1):
            if len(fb) == 1:
                (p, a), = fb.items()
                vds = [{p: v} for v in range(a * s + 1)]
            else:
                vds = [{p: random.randint(0, a * s) for p, a in fb.items()} for _ in range(40)]
                vds += [{p: 0 for p in fb}, {p: a * s for p, a in fb.items()}]
                vds += [{p: (a * s) // 2 for p, a in fb.items()}]
            for vd in vds:
                t = run_val(fb, s, e, vd)
                cnt += 1
                tight += (t == q_of(s))
print(f"valuations: {cnt} runs (b up to 30030, s up to 4097, both parities), all assertions hold; "
      f"runs using exactly q tests: {tight}")
