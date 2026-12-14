#!/usr/bin/env python3
"""check2: big-integer reference for the ends and the digits (own code, from the definitions of [C12]).
   python3 -I mycheck.py selftest            J, K by brute big integers vs ./myends on small bases (all digits)
   python3 -I mycheck.py wit FILE            check every witness line "W b x L|H k p d" of probe.c
"""
import sys, os, subprocess, random

def brute_JK(b, x):
    m = b - 1; L = (b + 4) // 5; K = L + 5
    P = b ** K
    sq = (x * x * pow(m * m, -1, P)) % P               # b-adic x^2/m^2
    cb = (-(x ** 3) * pow(m ** 3, -1, P)) % P          # b-adic -x^3/m^3
    def dig(N, k): return (N // b ** k) % b
    seen = set(); J = 0
    for v in range(L - 1):
        a, c = dig(sq, v), dig(cb, v)
        if a in seen: break
        seen.add(a)
        if c in seen: break
        seen.add(c); J = v + 1
    else:
        J = L - 1
    # real digits after the point
    rs = (x * x * b ** K) // (m * m); rc = (x ** 3 * b ** K) // (m ** 3)
    def rdig(N, j): return (N // b ** (K - j)) % b
    z2 = 0
    while rdig(rs, z2 + 1) == 0: z2 += 1
    z3 = 0
    while rdig(rc, z3 + 1) == 0: z3 += 1
    seen = set(); Kx = L - 1
    for u in range(1, L):
        bad = False
        if u >= 3 and u - 3 >= z2 + 1:
            d = rdig(rs, u - 3)
            if d in seen: bad = True
            seen.add(d)
        if not bad and u >= 4 and u - 4 >= z3 + 1:
            d = rdig(rc, u - 4)
            if d in seen: bad = True
            seen.add(d)
        if bad: Kx = u - 1; break
    return J, Kx, sq, cb, rs, rc, K

# digit formulas used for the witnesses (own derivation; tested against brute in selftest)
def badic_sq(b, x, k):       # digit k >= 0 of the b-adic x^2/m^2 = 1 + (-(m^2-x^2)/m^2), with the carry of the +1
    m = b - 1; D = m * m
    A = D - x * x
    def e(j): return b * (A * pow(b, -(j + 1), D) % D) // D
    carry = 1
    for j in range(k + 1):
        if carry == 0: return e(k)
        d = e(j) + carry
        if d == b: d, carry = 0, 1
        else: carry = 0
        if j == k: return d
def badic_cb(b, x, k):       # digit k >= 0 of the b-adic -x^3/m^3
    m = b - 1; D = m ** 3
    R = x ** 3 * pow(b, -(k + 1), D) % D
    return b * R // D
def real_sq(b, x, j):
    m = b - 1; D = m * m; return b * (x * x * pow(b, j - 1, D) % D) // D
def real_cb(b, x, j):
    m = b - 1; D = m ** 3; return b * (x ** 3 * pow(b, j - 1, D) % D) // D

def selftest():
    here = os.path.dirname(os.path.abspath(__file__))
    rnd = random.Random(7)
    Ms = [11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, 71, 101, 103, 211, 307]
    lines = []; ref = {}
    for M in Ms:
        b = 9 * M + 1; m = b - 1
        xs = list(range(1, m))
        if M > 70: xs = rnd.sample(xs, 150)
        lines.append('%d list %s' % (M, ' '.join(map(str, xs))))
        for x in xs:
            J, K, sq, cb, rs, rc, KK = brute_JK(b, x)
            ref[(M, x)] = (J, K)
            # digit formulas
            for k in range(0, min(40, KK)):
                d = badic_sq(b, x, k)
                assert d == (sq // b ** k) % b, ('sq', b, x, k)
                assert badic_cb(b, x, k) == (cb // b ** k) % b
                if k >= 1:
                    assert real_sq(b, x, k) == (rs // b ** (KK - k)) % b
                    assert real_cb(b, x, k) == (rc // b ** (KK - k)) % b
    out = subprocess.run([os.path.join(here, 'myends')], input='\n'.join(lines) + '\n', capture_output=True, text=True).stdout
    bad = 0; n = 0
    for ln in out.splitlines():
        f = ln.split()
        if f[0] != 'D': continue
        M, x, J, K = int(f[1]), int(f[2]), int(f[4]), int(f[5]); n += 1
        if ref[(M, x)] != (J, K): bad += 1; print('MISMATCH', M, x, (J, K), ref[(M, x)]) if bad < 10 else None
    print('selftest: %d digits compared, %d mismatches; digit formulas asserted' % (n, bad))

def wit(fn):
    n = bad = carry = 0; nU = 0; bases = set()
    for ln in open(fn):
        f = ln.split()
        if not f: continue
        if f[0] == 'U': nU += 1; continue
        if f[0] != 'W': continue
        b, x, side, k, p, d = int(f[1]), int(f[2]), f[3], int(f[4]), int(f[5]), int(f[6])
        m = b - 1; C = -(-177 * m // 2000); n += 1; bases.add(b)
        ok = True
        if side == 'L':
            ok &= -C <= k <= -1 and 2 <= p <= C - 1
            dc = badic_cb(b, x, -k - 1); ds = badic_sq(b, x, p)
            if ds is None: carry += 1; ok = False
            ok &= dc == d and ds == d
        else:
            ok &= 2 <= k <= C - 5 and 2 <= p <= C - 3
            ok &= real_cb(b, x, k + 1) == d and real_sq(b, x, p) == d
        if not ok:
            bad += 1
            if bad < 20: print('BAD', ln.strip())
    print('witnesses %d in %d bases, wrong %d, carry-ambiguous %d, U lines %d' % (n, len(bases), bad, carry, nU))

if __name__ == '__main__':
    if sys.argv[1] == 'selftest': selftest()
    elif sys.argv[1] == 'wit': wit(sys.argv[2])
