#!/usr/bin/env python3
"""referee B, experiment 2: digit lists for lemma9.c.  Lines "M x tag".
  class:  every digit of the 16 classes of Theorem B at one prime (first prime >= 1,777,778) -- own enumeration;
  exc:    the digits of the first K lines of exc_digits.in (primes just above 1,777,778);
  border: digits with N_r <= |nu_M(r)| <= N_r + 6 for some r (just outside the exceptional set), at primes
          1,777,778 <= M <= 3,000,000: from the prime factors of q0^2 nu^3 - r^3 tau^2 (own factoring).
usage: gen2.py exc_digits.in K"""
import sys
from math import gcd
N = [0, 1043, 810, 735, 544, 311, 147, 129, 88, 79, 61, 55, 46]
CL = [(2, t) for t in (7, 11, 25, 29, 43, 47, 61, 65)] + [(4, t) for t in (5, 13, 23, 31, 41, 49, 59, 67)]
def isprime(n):
    if n < 2: return False
    i = 2
    while i * i <= n:
        if n % i == 0: return False
        i += 1
    return True
def lifts(M, q0, tau, x0):
    m = 9 * M; out = []
    for i in range(9):
        x = x0 + i * M
        if x % 3 == 0 or x % M == 0: continue
        X = pow(x, 3, m)
        if (q0 * X - tau) % m: continue
        if gcd((q0 * X - tau) // m, q0) != 1: continue
        out.append(x)
    return out
def cres(a, n):
    a %= n
    return a - n if a > n // 2 else a
def profile_ok(M, x):
    s = x * x % M
    return all(abs(cres(r * s, M)) >= N[r] for r in range(1, 13))
out = []
# class digits at the first prime >= 1777778
M = 1777778
while not isprime(M): M += 1
tg = {}
for q0, t in CL:
    for sg in (1, -1):
        tg.setdefault(sg * t * pow(q0, -1, M) % M, []).append((q0, sg * t))
for x0 in range(1, M):
    c = x0 * x0 % M * x0 % M
    if c in tg:
        for q0, tau in tg[c]:
            for x in lifts(M, q0, tau, x0):
                out.append((M, x, 'class' if profile_ok(M, x) else 'class-exc'))
# exceptional digits
K = int(sys.argv[2])
for k, line in enumerate(open(sys.argv[1])):
    if k >= K: break
    f = list(map(int, line.split()))
    Mx = (f[0] - 1) // 9
    for x in f[2:]: out.append((Mx, x, 'exc'))
# border digits
small = [p for p in range(2, 1800) if isprime(p)]
seen = set(); nb = 0
for q0, t in CL:
    for r in range(1, 13):
        for a in range(N[r], N[r] + 7):
            for nu in (a, -a):
                D = abs(q0 * q0 * nu ** 3 - r ** 3 * t * t)
                for p in small:
                    while D % p == 0: D //= p
                # what is left: a product of primes >= 1800; look for a factor in [1777778, 3e6]
                for P in range(1777778, 3000001) if False else []:
                    pass
                cand = []
                if 1777778 <= D <= 3000000 and isprime(D): cand.append(D)
                else:
                    # D may be P * (cofactor < 1800^... ) -- try dividing by primes up to D / 1777778
                    lim = D // 1777778
                    p = 1801
                    while p <= lim and p <= 200000:
                        if D % p == 0:
                            Q = D // p
                            if 1777778 <= Q <= 3000000 and isprime(Q): cand.append(Q)
                        p += 2
                for P in cand:
                    for sg in (1, -1):
                        x0 = sg * t * r * pow(q0 * nu, -1, P) % P
                        for x in lifts(P, q0, sg * t, x0):
                            if (P, x) in seen: continue
                            seen.add((P, x))
                            if profile_ok(P, x):
                                out.append((P, x, 'border')); nb += 1
for M, x, tag in out:
    print(M, x, tag)
sys.stderr.write('digits %d (border %d)\n' % (len(out), nb))
