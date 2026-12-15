#!/usr/bin/env python3
"""Independent reference for conjectures 8 and 9, written from the Lean definitions
(dan-1130 conjectures/lean/NicenessConjectures/{Basic,Statements}.lean) only.

  python3 ref.py q8 B        literal brute force of Q b 1 2 j over range(b^rootBound b 1 2)
  python3 ref.py p3 B        literal brute force of P3 b and N3 b over cubeRange b
  python3 ref.py e3 B...     exact N3 (closed form), beta3, E3 as fractions and decimals
  python3 ref.py cand8 B...  exact candidate count and n-range for conj 8 (closed form)
  python3 ref.py classes8 B / classes9 B   residues mod b-1 allowed by the digit-sum condition
"""
import sys
from fractions import Fraction
from math import factorial


def digits(b, x):  # Nat.digits: least significant first, [] for 0
    out = []
    while x:
        out.append(x % b)
        x //= b
    return out


def ln(b, x):
    return len(digits(b, x))


def iroot(x, k):  # floor of k-th root, exact
    lo, hi = 0, 1
    while hi ** k <= x:
        hi *= 2
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid ** k <= x:
            lo = mid
        else:
            hi = mid
    return lo


def level_of(b, w):
    """Return (pair_balanced, evenDoubled, oddDoubled) as in Basic.lean."""
    m = b // 2
    pb = all(w.count(2 * i) + w.count(2 * i + 1) == 2 for i in range(m))
    ev = sum(1 for i in range(m) if w.count(2 * i) == 2)
    od = sum(1 for i in range(m) if w.count(2 * i + 1) == 2)
    return pb, ev, od


def q8_brute(b):
    rb = (b - 2) // 3 + 1
    tgt = b * (b - 1) // 2
    Q = {}
    cand = 0
    for n in range(b ** rb):
        n2 = n * n
        if ln(b, n) + ln(b, n2) != b:
            continue
        if (n + n2) % (b - 1) != tgt % (b - 1):
            continue
        cand += 1
        w = digits(b, n) + digits(b, n2)
        pb, ev, od = level_of(b, w)
        if pb:
            # AtLevel b j requires ev = j and od = j; record mismatch explicitly
            key = ev if ev == od else ("mismatch", ev, od)
            Q[key] = Q.get(key, 0) + 1
    return cand, Q


def p3_brute(b):
    top = b ** ((b - 1) // 3 + 1)
    tgt = b * (b - 1) // 2
    p3 = n3 = 0
    hits = []
    for n in range(top):
        c = n ** 3
        d = digits(b, c)
        if sorted(d) == list(range(b)):
            p3 += 1
            hits.append(n)
        if len(d) == b and c % (b - 1) == tgt % (b - 1):
            n3 += 1
    return p3, n3, hits


def cube_range(b):
    lo = iroot(b ** (b - 1) - 1, 3) + 1  # smallest n with n^3 >= b^(b-1)
    hi = iroot(b ** b - 1, 3)            # largest n with n^3 < b^b
    assert lo ** 3 >= b ** (b - 1) and (lo - 1) ** 3 < b ** (b - 1)
    assert hi ** 3 < b ** b and (hi + 1) ** 3 >= b ** b
    assert hi < b ** ((b - 1) // 3 + 1)
    return lo, hi


def count_class(lo, hi, r, h):  # #{n in [lo,hi] : n = r mod h}
    if hi < lo:
        return 0
    first = lo + ((r - lo) % h)
    return 0 if first > hi else (hi - first) // h + 1


def classes9(b):
    h = b - 1
    tgt = (b * (b - 1) // 2) % h
    return [r for r in range(h) if pow(r, 3, h) == tgt % h] if h > 1 else [0]


def classes8(b):
    h = b - 1
    tgt = (b * (b - 1) // 2) % h
    return [r for r in range(h) if (r + r * r) % h == tgt]


def n3_exact(b):
    lo, hi = cube_range(b)
    return sum(count_class(lo, hi, r, b - 1) for r in classes9(b)), lo, hi


def beta3(b):
    good = 0
    for t in range(b ** 3):
        c = t ** 3
        ds = [c // b ** i % b for i in range(3)]
        if len(set(ds)) == 3:
            good += 1
    return Fraction(good, b ** 3) / ((1 - Fraction(1, b)) * (1 - Fraction(2, b))), good


def e3(b):
    n3, lo, hi = n3_exact(b)
    be, good = beta3(b)
    return Fraction(n3 * (b - 1) * factorial(b), b ** b) * be, n3, be, good, lo, hi


def ranges8(b):
    """All (k, first n, last n) with len(n)=k, len(n^2)=b-k, n < b^rootBound b 1 2."""
    rb = (b - 2) // 3 + 1
    out = []
    for k in range(1, rb + 1):
        lo = max(b ** (k - 1), iroot(b ** (b - k - 1) - 1, 2) + 1)
        hi = min(b ** k - 1, iroot(b ** (b - k) - 1, 2))
        if lo <= hi:
            assert ln(b, lo) == k and ln(b, lo * lo) == b - k
            assert ln(b, hi) == k and ln(b, hi * hi) == b - k
            out.append((k, lo, hi))
    return out


def cand8(b):
    tot = 0
    for k, lo, hi in ranges8(b):
        tot += sum(count_class(lo, hi, r, b - 1) for r in classes8(b))
    return tot


if __name__ == "__main__":
    cmd = sys.argv[1]
    bs = [int(x) for x in sys.argv[2:]]
    for b in bs:
        if cmd == "q8":
            cand, Q = q8_brute(b)
            print(f"q8 b={b} cand={cand} Q={sorted(Q.items(), key=str)} closedform_cand={cand8(b)}")
        elif cmd == "p3":
            p3, n3, hits = p3_brute(b)
            print(f"p3 b={b} P3={p3} N3={n3} N3_closed={n3_exact(b)[0]} hits={hits}")
        elif cmd == "e3":
            E, n3, be, good, lo, hi = e3(b)
            print(f"e3 b={b} N3={n3} n_range=[{lo},{hi}] classes={classes9(b)} beta_good={good}/{b**3} "
                  f"beta={float(be):.6f} E3={float(E):.4f}")
        elif cmd == "cand8":
            print(f"cand8 b={b} ranges={ranges8(b)} classes={classes8(b)} cand={cand8(b)}")
        elif cmd == "classes9":
            print(b, classes9(b))
        elif cmd == "classes8":
            print(b, classes8(b))
