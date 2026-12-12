"""Line E probe 2: number of missing digit values among ALL b digits of n^2, n^3 for random roots n in I_b,
against the occupancy model (b independent uniform digits): mean b(1-1/b)^b, variance
b(1-1/b)^b + b(b-1)(1-2/b)^b - b^2(1-1/b)^(2b). Also the same count over a 'middle' window only.
Usage: python3 -I probe_occ.py b samples seed"""
import sys, random
from math import isqrt

def digits(x, b):
    out = []
    while x:
        x, r = divmod(x, b)
        out.append(r)
    return out

def length(x, b):
    return len(digits(x, b))

def main():
    b, N, seed = map(int, sys.argv[1:4])
    rng = random.Random(seed)
    L = (b + 3) // 5
    lo, hi = b ** (L - 1), b ** L
    # I_b is an interval [N1, N2): find it by bisection on f(n) = len(n^2)+len(n^3) (nondecreasing)
    f = lambda n: length(n * n, b) + length(n ** 3, b)
    def first_ge(target):
        l, h = lo, hi
        while l < h:
            mid = (l + h) // 2
            if f(mid) >= target: h = mid
            else: l = mid + 1
        return l
    N1, N2 = first_ge(b), first_ge(b + 1)
    assert N1 < N2 and f(N1) == b and f(N2 - 1) == b
    miss, missmid = [], []
    edge = 3
    for _ in range(N):
        n = rng.randrange(N1, N2)
        d2, d3 = digits(n * n, b), digits(n ** 3, b)
        assert len(d2) + len(d3) == b
        miss.append(b - len(set(d2) | set(d3)))
        mid = d2[edge:len(d2) - edge] + d3[edge:len(d3) - edge]
        missmid.append((b, len(mid), b - len(set(mid))))
    mu = b * (1 - 1 / b) ** b
    var = mu + b * (b - 1) * (1 - 2 / b) ** b - mu * mu
    m = sum(miss) / N
    v = sum((x - m) ** 2 for x in miss) / (N - 1)
    g = missmid[0][1]
    mug = b * (1 - 1 / b) ** g
    varg = mug + b * (b - 1) * (1 - 2 / b) ** g - mug * mug
    mm = sum(x[2] for x in missmid) / N
    vm = sum((x[2] - mm) ** 2 for x in missmid) / (N - 1)
    print(f"b={b} |I_b|={N2 - N1} samples={N}: all digits: mean missing {m:.3f} (model {mu:.3f}, se {(v / N) ** 0.5:.3f}),"
          f" var {v:.3f} (model {var:.3f}); middle (edge {edge} each end, g={g}): mean {mm:.3f} (model {mug:.3f}),"
          f" var {vm:.3f} (model {varg:.3f})")

main()
