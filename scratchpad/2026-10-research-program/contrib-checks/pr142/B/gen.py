"""PR 142 referee B: test cases (m, x, Z, H, tag) for the ends program.
x ranges over Z*zeta mod m, zeta a cube root of unity mod m (all of them, by CRT), Z in {1,-1,2,-2};
kept when x is a unit and H = m/gcd(m, x - Z) <= HMAX.  Also records the odd divisors of m in the
ranges of no_long ([65,231] for |Z| = 1, [65,159] for |Z| = 2)."""
import sys, random
from math import gcd

def factor(n):
    f = {}
    d = 2
    while d * d <= n:
        while n % d == 0:
            f[d] = f.get(d, 0) + 1
            n //= d
        d += 1 if d == 2 else 2
    if n > 1:
        f[n] = f.get(n, 0) + 1
    return f

def roots_pp(p, a):
    q = p ** a
    if p == 3:
        if a == 1:
            return [1]
        return [1, 1 + 3 ** (a - 1), 1 + 2 * 3 ** (a - 1)]
    if p % 3 == 1:
        # the three cube roots of unity mod p^a: g^((phi)/3 * i)
        phi = q // p * (p - 1)
        for g in range(2, p):
            w = pow(g, phi // 3, q)
            if w != 1:
                return [1, w, w * w % q]
    return [1]

def cube_roots_unity(m):
    rs = [(1, 1)]  # (residue, modulus)
    for p, a in factor(m).items():
        q = p ** a
        new = []
        for r, M in rs:
            for s in roots_pp(p, a):
                # CRT
                t = (s - r) * pow(M, -1, q) % q
                new.append(((r + M * t) % (M * q), M * q))
        rs = new
    out = sorted({r for r, _ in rs})
    for z in out:
        assert pow(z, 3, m) == 1
    return out

def odd_divs_in(m, lo, hi):
    return [h for h in range(lo, hi + 1, 2) if m % h == 0]

def cases(m, hmax, tag):
    out = []
    for zeta in cube_roots_unity(m):
        for Z in (1, -1, 2, -2):
            x = Z * zeta % m
            if x < 1 or gcd(x, m) != 1:
                continue
            assert (x ** 3 - Z ** 3) % m == 0
            H = m // gcd(m, x - Z)
            if H > hmax:
                continue
            lo, hi = (65, 231) if abs(Z) == 1 else (65, 159)
            od = odd_divs_in(m, lo, hi)
            out.append((m, x, Z, H, tag, ",".join(map(str, od)) or "-"))
    return out

def feasible_H(h):
    """h can be m/gcd(m, zeta - 1) for a cube root of unity zeta: h odd, 3-part at most 3,
    all other primes = 1 mod 3"""
    if h % 2 == 0 or h % 9 == 0:
        return False
    f = factor(h)
    return all(p == 3 or p % 3 == 1 for p in f)

if __name__ == "__main__":
    mode = sys.argv[1]
    random.seed(142)
    rows = []
    if mode == "sweep":
        lo, n, hmax = int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])
        for m in range(lo, lo + n):
            rows += cases(m, hmax, "sweep")
    elif mode == "list":  # explicit moduli, all H kept
        for m in map(int, sys.argv[2:]):
            rows += cases(m, 10 ** 12, "list")
    elif mode == "target":
        base = int(sys.argv[2])
        Hs = [h for h in range(3, 240) if feasible_H(h)]
        for h in Hs:
            hp = h // 3 if h % 3 == 0 else h  # 3 in H needs 9 | m with 3 || H
            pre = 9 * hp if h % 3 == 0 else h
            # D forms: prime, power of 2, power of a prime 2 mod 3, product of two primes, with a cube-free root
            forms = []
            # D prime (coprime to h)
            d = base // pre + 1
            while True:
                if gcd(d, 3 * h) == 1 and len(factor(d)) == 1 and list(factor(d).values()) == [1]:
                    break
                d += 1
            forms.append(("Dprime", pre * d))
            k = 1
            while pre * 2 ** k < base:
                k += 1
            forms.append(("D2pow", pre * 2 ** k))
            k = 1
            while pre * 5 ** k < base:
                k += 1
            forms.append(("D5pow", pre * 5 ** k))
            # D composite random, odd
            d = base // pre + random.randrange(1, 10 ** 5)
            d |= 1
            forms.append(("Dcomp", pre * d))
            for tag, m in forms:
                for r in cases(m, 300, tag + ":" + str(h)):
                    rows.append(r)
    for r in rows:
        print(*r)
