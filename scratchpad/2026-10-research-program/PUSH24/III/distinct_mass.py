"""PUSH24/III: Fourier l1 mass of f = 1[x_1..x_m pairwise distinct] on (Z/b)^m, exactly, small cases.
fhat(t) = b^-m sum_{x distinct} e(-t.x/b) = b^-m sum_pi mu(pi) prod_{B in pi} b*[sum_{p in B} t_p = 0 mod b]
(Moebius inversion on the partition lattice, mu(pi) = prod (-1)^(|B|-1) (|B|-1)!).  Prints mass, mass/fhat(0) and
m!, and the per-position growth (mass/fhat(0))^(1/m).
Run: nice -n 19 timeout 300 python3 -I distinct_mass.py
"""
import itertools, math


def set_partitions(seq):
    if not seq:
        yield []
        return
    first, rest = seq[0], seq[1:]
    for p in set_partitions(rest):
        for i in range(len(p)):
            yield p[:i] + [[first] + p[i]] + p[i + 1:]
        yield [[first]] + p


def mass(b, m):
    parts = []
    for p in set_partitions(list(range(m))):
        mu = 1
        for B in p:
            mu *= (-1) ** (len(B) - 1) * math.factorial(len(B) - 1)
        parts.append((mu, p, b ** len(p)))
    tot = 0.0
    f0 = None
    for t in itertools.product(range(b), repeat=m):
        v = 0
        for mu, p, w in parts:
            ok = True
            for B in p:
                if sum(t[i] for i in B) % b:
                    ok = False; break
            if ok:
                v += mu * w
        v /= b ** m
        if f0 is None:
            f0 = v
        tot += abs(v)
    return tot, f0


for b, m in ((8, 2), (8, 3), (8, 4), (8, 5), (12, 3), (12, 4), (12, 5), (16, 3), (16, 4), (20, 4)):
    M, f0 = mass(b, m)
    print("b=%2d m=%d  mass=%.4f  fhat(0)=%.4f  ratio=%.3f  m!=%d  ratio^(1/m)=%.3f  b^(1/4)=%.2f" % (
        b, m, M, f0, M / f0, math.factorial(m), (M / f0) ** (1 / m), b ** 0.25), flush=True)
