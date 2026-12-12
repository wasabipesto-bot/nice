"""Exact checks of the advisor's turn-2 predictions at b = 40, s = t = 4, w = 1 (experiments 1, 2, 4) and Lemma 5
on small bases.  usage: python3 -I t6_turn2.py [part]"""
import sys, os, random, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import rng, ndig
part = sys.argv[1] if len(sys.argv) > 1 else "all"
b = 40; s = 4; M = b ** s; Q = b
lo, hi = rng(b)


def low_pass(y, b=40, s=4):
    ds = []
    for z in (y * y, y ** 3):
        for _ in range(s):
            ds.append(z % b); z //= b
    return len(set(ds)) == 2 * s


def cen(v, M):
    v %= M
    return v - M if v > M // 2 else v


if part in ("all", "range"):
    x0 = -(-lo // M); print("range", lo, hi, "40^(8-1/3) =", 40 ** (8 - 1 / 3), "H approx", (hi - lo + 1) / M)

if part in ("all", "e1"):
    D = 64000; E = M // 420
    tot = sum(1 for y in range(M) if abs(cen(2 * D * y, M)) <= E and abs(cen(3 * D * y * y, M)) <= E)
    lp = sum(1 for y in range(M) if abs(cen(2 * D * y, M)) <= E and abs(cen(3 * D * y * y, M)) <= E and low_pass(y))
    print(f"E1: D=64000 both bounds: {tot} (pred 128000); with low mask {lp} (pred 0)")

if part in ("all", "e2"):
    from math import gcd, isqrt
    m = M // 2
    def divisors(n):
        for d in range(1, isqrt(n) + 1):
            if n % d == 0:
                yield d
                if d * d != n:
                    yield n // d
    exc = set()
    for k in range(-14, 15):
        if k == 0: continue
        for D in divisors(3 * k * k):
            if D > 399: continue
            g = gcd(D, m)
            if k % g: continue
            mod = m // g
            y0 = ((k // g) * pow(D // g, -1, mod)) % mod
            for j in range(2 * g):
                y = y0 + j * mod
                if low_pass(y): exc.add(y)
    print(f"E2: exception candidates (bound 8400): {len(exc)}")
    # independent check: for every D <= 399 enumerate all y with |center(2Dy)| <= 28 by solving 2Dy = e (mod M),
    # then test the cube residue and the low mask (does not use the cone argument)
    found = set()
    for D in range(1, 400):
        g = gcd(2 * D, M); mm = M // g; inv = pow((2 * D) // g, -1, mm)
        for e in range(-28, 29):
            if e % g: continue
            y0 = (e // g) * inv % mm
            for j in range(g):
                y = y0 + j * mm
                if abs(cen(3 * D * y * y, M)) <= 28 and low_pass(y):
                    found.add(y)
    print(f"E2 independent: low-passing y with some D<=399, |v|,|u|<=28: {len(found)}; not in advisor's set: {len(found - exc)}; in set but not found: {len(exc - found)}")
    open("e2_exc.txt", "w").write("\n".join(map(str, sorted(exc))))
