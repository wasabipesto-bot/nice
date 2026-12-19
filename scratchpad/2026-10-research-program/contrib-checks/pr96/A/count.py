"""Referee A, PR 96, planning measurement: at real moduli m, count non-unit digits x of the seven rows
(g,d) by branch of the dichotomy:
 (i)  exists Q<=64: Q*(x^3/g) mod m in [1,300] or [m-300,m-1]
 (ii) exists (l,N) in caps[(g,d)], n=+-N: Z/gcd(Z, l*(x^2/g)+n) <= caps[(g,d)][(l,N)],  Z = m/d
Usage: python3 count.py caps.txt m1 m2 ...   (caps.txt: python literal {(g,d): {(l,N): r}})
"""
import sys
import ast
from math import gcd


def factor(n):
    f = {}
    p = 2
    while p * p <= n:
        while n % p == 0:
            f[p] = f.get(p, 0) + 1
            n //= p
        p += 1
    if n > 1:
        f[n] = f.get(n, 0) + 1
    return f


def divisors(fac):
    ds = [1]
    for p, e in fac.items():
        ds = [d * p ** k for d in ds for k in range(e + 1)]
    return ds


def goodC(m):
    S = set()
    for Q in range(1, 65):
        e = gcd(Q, m)
        me = m // e
        inv = pow(Q // e, -1, me) if me > 1 else 0
        for t in list(range(1, 301)) + list(range(-300, 0)):
            if t % e:
                continue
            c0 = (t // e) * inv % me
            for k in range(e):
                S.add(c0 + k * me)
    return S


def goodS(Z, caps):
    fac = factor(Z)
    divs = divisors(fac)
    S = set()
    for (l, N), cap in caps.items():
        for n in (N, -N):
            for D in divs:
                if Z // D > cap:
                    continue
                if gcd(l, D) != 1:
                    continue
                s0 = (-n) * pow(l, -1, D) % D if D > 1 else 0
                for k in range(Z // D):
                    S.add(s0 + k * D)
    return S


def run(m, caps):
    fac = factor(m)
    assert m % 5 and m % 4 != 2
    rows = {}
    C = goodC(m)
    for p in (2, 3, 7):
        if m % p:
            continue
        for x in range(p, m, p):
            g = gcd(m, x * x)
            if g not in (3, 4, 7, 8, 9) or g % p:
                continue
            d = gcd(m, x * x * x)
            key = (g, d)
            if key not in rows:
                Z = m // d
                rows[key] = [0, 0, 0, 0, 0, goodS(Z, caps.get(key, {})), Z]
            rw = rows[key]
            rw[0] += 1
            b1 = ((x * x * x) // g) % m in C
            b2 = ((x * x) // g) % rw[6] in rw[5]
            rw[1] += b1
            rw[2] += b2
            rw[3] += (b2 and not b1)
            rw[4] += (b1 and b2)
    print('m=%d = %s' % (m, ' * '.join('%d^%d' % kv if kv[1] > 1 else str(kv[0]) for kv in sorted(fac.items()))))
    for key in sorted(rows):
        rw = rows[key]
        print('  (g,d)=%s  digits=%d  branch(i)=%d  branch(ii)=%d  (ii) not (i)=%d  both=%d  |goodS|=%d  Z=%d' % (
            key, rw[0], rw[1], rw[2], rw[3], rw[4], len(rw[5]), rw[6]), flush=True)


if __name__ == '__main__':
    caps = ast.literal_eval(open(sys.argv[1]).read())
    for m in map(int, sys.argv[2:]):
        run(m, caps)
