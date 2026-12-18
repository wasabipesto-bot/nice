#!/usr/bin/env python3
"""Referee B, PR 78: class digits of the five g = 9 classes for chosen moduli (own code, stdlib only).

x = 3y, Q*x^3 = 9mA + e*T.  Output lines: tag m x Q T e  (one task per digit) to stdout.
"""
import random, sys, math

random.seed(78)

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

def isprime(n):
    if n < 2: return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0: return n == p
    d, s = n - 1, 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        x = pow(a, d, n)
        if x in (1, n - 1): continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1: break
        else:
            return False
    return True

# --- polynomial arithmetic mod (f, p) for f = y^3 - c (Cantor-Zassenhaus splitting) ---
def pmod(a, f, p):
    a = [v % p for v in a]
    while len(a) >= len(f):
        if a[-1] == 0: a.pop(); continue
        coef = a[-1] * pow(f[-1], -1, p) % p
        sh = len(a) - len(f)
        for i in range(len(f)):
            a[sh + i] = (a[sh + i] - coef * f[i]) % p
        a.pop()
    while a and a[-1] == 0: a.pop()
    return a

def pmul(a, b, f, p):
    r = [0] * (len(a) + len(b) - 1) if a and b else []
    for i, u in enumerate(a):
        for j, v in enumerate(b):
            r[i + j] = (r[i + j] + u * v) % p
    return pmod(r, f, p)

def ppow(a, e, f, p):
    r = [1]
    while e:
        if e & 1: r = pmul(r, a, f, p)
        a = pmul(a, a, f, p); e >>= 1
    return r

def pgcd(a, b, p):
    while b:
        a, b = b, pmod(a, b, p)
    if a:
        inv = pow(a[-1], -1, p); a = [v * inv % p for v in a]
    return a

def roots_mod_p(c, p):
    c %= p
    if p < 2000:
        return [y for y in range(p) if (y * y * y - c) % p == 0]
    if c == 0:
        return [0]
    if p % 3 == 2:
        return [pow(c, (2 * p - 1) // 3, p)]
    if pow(c, (p - 1) // 3, p) != 1:
        return []
    out, todo = [], [[(-c) % p, 0, 0, 1]]
    while todo:
        f = todo.pop()
        if len(f) == 2:
            out.append((-f[0]) * pow(f[1], -1, p) % p); continue
        while True:
            d = random.randrange(p)
            g = ppow([d, 1], (p - 1) // 2, f, p)
            g = (g + [0]) if g else [0]
            g[0] = (g[0] - 1) % p
            while g and g[-1] == 0: g.pop()
            h = pgcd(f, g, p)
            if 1 < len(h) < len(f):
                todo.append(h)
                # quotient f / h
                q, rem = [], f[:]
                while len(rem) >= len(h):
                    coef = rem[-1]; sh = len(rem) - len(h)
                    q.append((sh, coef))
                    for i in range(len(h)): rem[sh + i] = (rem[sh + i] - coef * h[i]) % p
                    rem.pop()
                qq = [0] * (len(f) - len(h) + 1)
                for sh, coef in q: qq[sh] = coef
                todo.append(qq)
                break
    return sorted(set(out))

def roots_mod_pk(c, p, k):
    sols = roots_mod_p(c, p)
    pk = p
    for _ in range(1, k):
        nxt = set()
        for y in sols:
            for t in range(p if p < 50 else 1):
                pass
            if p < 50:
                for t in range(p):
                    z = y + t * pk
                    if (z ** 3 - c) % (pk * p) == 0: nxt.add(z)
            else:  # Hensel, derivative 3y^2 invertible (y != 0 mod p as c is a unit)
                z = y - (y ** 3 - c) * pow(3 * y * y, -1, pk * p)
                z %= pk * p
                assert (z ** 3 - c) % (pk * p) == 0
                nxt.add(z)
        sols = sorted(nxt); pk *= p
    return sols

def cube_roots(c, M, cap=10**6):
    """All y mod M with y^3 = c mod M (M >= 1)."""
    if M == 1: return [0]
    res = [(0, 1)]
    for p, k in factor(M).items():
        pk = p ** k
        r = roots_mod_pk(c % pk, p, k)
        new = []
        for (y, mod) in res:
            for z in r:
                # CRT
                t = ((z - y) * pow(mod, -1, pk)) % pk
                new.append((y + mod * t, mod * pk))
        if len(new) > cap:
            new = random.sample(new, cap)
        res = new
    return [y for y, _ in res]

CLASSES = [(1, 27), (1, 54), (2, 27), (2, 54), (3, 27)]

def class_digits(m, Q, T, e):
    """All x in [1, m-1] with gcd(x^2, m) = 9 and Q x^3 = e T (mod 9m)."""
    assert m % 9 == 0
    # Q*27*y^3 = 9mA + eT  <=>  9m | 27*Q*y^3 - eT
    if (Q * 27) % 81 == 0 and T % 81 != 0:
        pass
    out = set()
    # reduce: 9m | 27(Q y^3) - eT ; T in {27,54}: 9m | 27(Q y^3 - e T/27) <=> m/3 | Q y^3 - e*(T/27)
    t = T // 27
    M = m // 3
    if Q == 1:
        ys = cube_roots(e * t, M)
    elif Q == 2:
        if M % 2 == 1:
            ys = cube_roots(e * t * pow(2, -1, M), M)
        else:  # M even: need 2 y^3 = e t (mod M); t must be even, then y^3 = e t/2 (mod M/2)
            if t % 2: return []
            M2 = M // 2
            ys = []
            for y in cube_roots(e * (t // 2), M2):
                ys += [y, y + M2]
    else:  # Q == 3: 3 y^3 = e t (mod M), 3 | M: impossible since 3 does not divide e t
        assert M % 3 == 0
        ys = [] if (e * t) % 3 else None
        return ys
    for y in ys:
        x = 3 * (y % M)
        if 1 <= x <= m - 1 and math.gcd(x * x, m) == 9 and (Q * x ** 3 - e * T) % (9 * m) == 0:
            out.add(x)
    return sorted(out)

def brute_class_digits(m, Q, T, e):
    return [x for x in range(1, m) if math.gcd(x * x, m) == 9 and (Q * x ** 3 - e * T) % (9 * m) == 0]

def admissible(m):
    if m % 9 or m % 5 == 0 or m <= 16_000_000: return False
    n = m // 9
    f = factor(n)
    return any(p not in (2, 3) for p in f) and not isprime(n)

if __name__ == "__main__":
    mode = sys.argv[1]
    if mode == "selftest":
        # compare with brute force at small moduli of every shape (below the range: formula check only)
        bad = 0; tot = 0
        for m in [126, 189, 252, 378, 441, 567, 693, 882, 1001 * 9, 9 * 49 * 2, 9 * 7 * 11, 9 * 8 * 13, 9 * 27 * 7,
                  9 * 4 * 7 * 11, 9 * 121, 9 * 7 * 13 * 2, 9 * 16 * 7, 9 * 9 * 13]:
            for Q, T in CLASSES:
                for e in (1, -1):
                    a = class_digits(m, Q, T, e); b = brute_class_digits(m, Q, T, e)
                    tot += 1
                    if a != b:
                        bad += 1; print("MISMATCH", m, Q, T, e, a[:5], b[:5])
        print("selftest", tot, "class/sign cases, mismatches", bad)
        sys.exit(0)
    # mode tasks: lines "tag m" from argv file; per = digits per (class, sign)
    per = int(sys.argv[3])
    for line in open(sys.argv[2]):
        line = line.split('#')[0].strip()
        if not line: continue
        tag, m = line.split()[:2]; m = int(m)
        ok = admissible(m)
        f = factor(m)
        print(f"# {tag} m={m} factor={f} admissible={ok}", file=sys.stderr)
        for Q, T in CLASSES:
            for e in (1, -1):
                ds = class_digits(m, Q, T, e)
                if Q == 3: assert not ds
                sel = ds if len(ds) <= per else random.sample(ds, per)
                print(f"#   class ({Q},{T}) e={e}: {len(ds)} digits", file=sys.stderr)
                for x in sel:
                    print(tag, m, x, Q, T, e)
