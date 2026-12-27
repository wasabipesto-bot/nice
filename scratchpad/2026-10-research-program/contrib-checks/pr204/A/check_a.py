"""Referee A, PR 204: exact checks of the local identities and constants (own code, standard library)."""
from fractions import Fraction as Fr
from itertools import product
from math import gcd, isqrt


def V(y, k, p, R, i):
    """The integer in [0, b^i) that is 0 mod R^i and y^k mod p^i (NOTES §2)."""
    P = p**i
    return R**i * ((pow(y, k, P) * pow(R, -i, P)) % P)


def digits(n, b, m):
    out = []
    for _ in range(m):
        out.append(n % b)
        n //= b
    return out


def t_crt():
    n = 0
    for p, R, i in [(5, 2, 4), (7, 3, 3), (5, 6, 4), (11, 4, 3), (7, 10, 3)]:
        b = p * R
        for y in range(1, p**i):
            if y % p == 0:
                continue
            eta = (y * pow(R, -i, p**i)) % p**i
            for k in (2, 3):
                v = V(y, k, p, R, i)
                assert v == pow(R**i * eta, k) % b**i
                assert v % b**(i - 1) == V(y, k, p, R, i - 1)
                n += 1
    return n


def t_line(mutant=False):
    """§3.2: top-m word of y = x + p^r z shifts by R^m*(R^-i k x^(k-1) z mod p^m) mod b^m, when 2r >= i."""
    fails = n = 0
    cases = [(5, 2, 6, 2), (7, 3, 5, 2), (5, 6, 6, 3), (7, 4, 4, 2)]
    if mutant:
        cases = [(5, 2, 6, 4), (7, 3, 5, 3)]  # 2r < i
    for p, R, i, m in cases:
        b, r = p * R, i - m
        for y in range(2, p**i, p):
            x, z = y % p**r, y // p**r
            for k in (2, 3):
                lhs = V(y, k, p, R, i) // b**r
                sh = R**m * ((pow(R, -i, p**m) * k * pow(x, k - 1, p**m) * z) % p**m)
                rhs = (V(x, k, p, R, i) // b**r + sh) % b**m
                n += 1
                fails += lhs != rhs
    return n, fails


def t_initial(p, depth):
    """§2: at step l the number of digits t excluded (collision with 0, earlier letters, or each other) <= 4l+3."""
    R = 3 if p % 3 else 4
    b = p * R
    worst = {}
    for l in range(1, depth):
        mx = 0
        for y0 in range(2, p**l, p):
            old = digits(V(y0, 2, p, R, l), b, l) + digits(V(y0, 3, p, R, l), b, l)
            bad = 0
            for t in range(p):
                y = y0 + p**l * t
                a2 = V(y, 2, p, R, l + 1) // b**l
                a3 = V(y, 3, p, R, l + 1) // b**l
                if a2 == 0 or a3 == 0 or a2 == a3 or a2 in old or a3 in old:
                    bad += 1
            mx = max(mx, bad)
        worst[l] = mx
        assert mx <= 4 * l + 3, (p, l, mx)
    return worst


def t_unique():
    n = 0
    for p, k in [(5, 2), (7, 2), (11, 2), (13, 1), (5, 3)]:
        P = p**k
        for u in range(P):
            for v in range(P):
                if u % p == 0 and v % p == 0:
                    continue
                sols = [a for a in range(P) if a % p and (a * (2 * u + 3 * v * a)) % P == 0]
                assert len(sols) <= 1
                if v % p == 0:
                    assert not sols
                n += 1
    return n


def t_narrow():
    """(3): for each class C mod R^(n+1) and offset c, the n-letter words in C mod R^n whose next offset is c
    are one class mod R^(n+1), with count*R within R of p^n."""
    n_checks = 0
    for p, R, n in [(5, 3, 3), (7, 4, 2), (5, 6, 3), (7, 2, 4)]:
        b = p * R
        for C in range(R**(n + 1)):
            words = range(C % R**n, b**n, R**n)
            cnt = [0] * R
            for w in words:
                # the full (n+1)-letter word is w + b^n*d with d's offset forced
                offs = [c for c in range(R) if (w + b**n * c - C) % R**(n + 1) == 0]
                assert len(offs) == 1  # the next letter's offset is forced; its p letters all complete
                c = offs[0]
                assert (w - (C - b**n * c)) % R**(n + 1) == 0
                cnt[c] += 1
            for c in range(R):
                assert abs(cnt[c] * R - p**n) < R
                n_checks += 1
    return n_checks


def t_projection():
    """§3.4 identity: average over the p^(2l) refreshed pairs of the weight ratio equals the sequential draw mass."""
    def weight(word, p, R):
        if 0 in word or len(set(word)) != len(word):
            return Fr(0)
        cnt = {}
        for a in word:
            cnt[a % R] = cnt.get(a % R, 0) + 1
        w = Fr(1)
        for c, k in cnt.items():
            if k > p // 2:
                return Fr(0)
            mc = p - (c == 0)
            for j in range(k):
                w *= Fr(p, mc - j)
        return w

    parents = lost = 0
    for p, R, i, l in [(5, 3, 3, 1), (7, 4, 3, 2), (5, 4, 4, 2), (7, 2, 3, 1)]:
        b, j = p * R, i - l
        for y in range(2, p**j, p):
            low = [digits(V(y, k, p, R, j), b, j) for k in (2, 3)]
            old = low[0] + low[1]
            w0 = weight(old, p, R)
            if not w0:
                continue
            cls = [(V(y, k, p, R, i) // b**j) % R**l for k in (2, 3)]
            pools = [[digits(c + t * R**l, b, l) for t in range(p**l)] for c in cls]
            direct = sum((weight(old + u + v, p, R) for u in pools[0] for v in pools[1]), Fr(0)) / (w0 * p**(2 * l))

            # enumerate draws explicitly through the pools (each pool word = one path of offsets)
            mass = Fr(0)
            used0 = set(old) | {0}
            for u, v in product(*pools):
                used = set(used0)
                cnt = {}
                for a in old:
                    cnt[a % R] = cnt.get(a % R, 0) + 1
                pr = Fr(1, p**(2 * l))
                ok = True
                for a in [x for pair in zip(u, v) for x in pair]:
                    c = a % R
                    if a in used or cnt.get(c, 0) + 1 > p // 2:
                        ok = False
                        break
                    avail = (p - (c == 0)) - cnt.get(c, 0)
                    pr *= Fr(p, avail)
                    used.add(a)
                    cnt[c] = cnt.get(c, 0) + 1
                if ok:
                    mass += pr
            assert direct == mass and mass <= 1
            parents += 1
            lost += mass < 1
    return parents, lost


def t_constants():
    out = {}
    s = Fr(0)
    for k in range(1, 200):
        s += 2 * Fr(3, 16)**k
    out["2*sum(3/16)^k (to k=199) < 6/13"] = s < Fr(6, 13)
    ok = True
    for p in range(3, 400):
        for c0 in (0, 1):
            mc = p - c0
            F = Fr(1)
            for k in range(1, p // 2 + 1):
                F *= Fr(p, mc - (k - 1))
                ok &= F <= 2**k
    out["F_c(k) <= 2^k for k <= p//2, p < 400"] = ok
    out["lambda_s >= 3/4 for 12 <= b <= 10^5"] = all(
        1 - Fr(2 * ((b + 3) // 5 // 2), b) >= Fr(3, 4) for b in range(12, 10**5))
    out["lambda_s >= 3/4 fails at some b < 12"] = [b for b in range(2, 12) if 1 - Fr(2 * ((b + 3) // 5 // 2), b) < Fr(3, 4)]
    # §8 exponents with pi1 = 2/15, q0 = 1/3
    pi1, q0 = Fr(2, 15), Fr(1, 3)
    out["q0/2 - pi1"] = q0 / 2 - pi1
    out["1/6 - q0/4 - pi1/2"] = Fr(1, 6) - q0 / 4 - pi1 / 2
    out["pi1 < 1/6"] = pi1 < Fr(1, 6)
    # §3.1 exponent: 16m + m - i/2 + i/4 with m = i/100
    out["3.1 exponent per i"] = Fr(17, 100) - Fr(1, 4)
    # (1): smallest i with (m - 801)/2 >= i/400 + 1 (m = floor(i/100)); and m > h
    i = 1
    while not ((i // 100 - 801) / 2 >= i / 400 + 1):
        i += 1
    out["(1): smallest i with (m-l)/2 >= i/400 + 1"] = i
    out["(1): need p^(1/400-1/1000) > 1024, i.e. log2 p >"] = Fr(10, 1) / (Fr(1, 400) - Fr(1, 1000))
    return out


def t_section8():
    """P2 = first power of 2 >= p^4, Q = first power of 5 >= p^(5/2); R in [p^6.5, 10 p^6.5) and <= p^7."""
    def primes(n):
        s = bytearray([1]) * (n + 1)
        s[0:2] = b"\x00\x00"
        for q in range(2, isqrt(n) + 1):
            if s[q]:
                s[q * q::q] = bytearray(len(s[q * q::q]))
        return [q for q in range(n + 1) if s[q]]
    first_ok = None
    bad = []
    for p in primes(3000):
        if p < 7:
            continue
        P2 = 1
        while P2 < p**4:
            P2 *= 2
        Q = 1
        while Q * Q < p**5:  # Q >= p^(5/2)  <=>  Q^2 >= p^5
            Q *= 5
        R = P2 * Q
        ok = (R * R >= p**13 and R * R < 100 * p**13 and R <= p**7 and R >= p**6
              and gcd(p, R) == 1 and (p * R) % 20 == 0)
        if not ok:
            bad.append(p)
        elif first_ok is None:
            first_ok = p
    return first_ok, bad[-5:] if bad else []


if __name__ == "__main__":
    print("crt words", t_crt())
    print("line identity (cases, fails)", t_line())
    print("line identity MUTANT 2r<i (cases, fails; fails expected)", t_line(mutant=True))
    for p in (11, 13):
        print("initial depth, worst excluded per level, p =", p, t_initial(p, 3))
    print("simple-root pairs", t_unique())
    print("narrow classes", t_narrow())
    print("projection identity (parents, losing mass)", t_projection())
    for k, v in t_constants().items():
        print(k, ":", v)
    print("section 8: first prime with all conditions, last failures", t_section8())
