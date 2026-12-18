#!/usr/bin/env python3
# PR 80 referee A: own controls (standard library only). Written from the mathematics, not from the contribution's code.
#   mode "walls":  for each modulus/class digit, the divisor choice of the written proof, and for sampled window
#                  starts a the claimed wall s, its pair (scaled r) or the zero-residue chain: exact label equalities,
#                  and that the colliding positions lie in [a, a + 49m/500).
#   mode "brute":  longest run of pairwise distinct labels Z(k) over a scanned range (exact), vs ceil(49m/500).
# Z(k) = floor(b*{F(k)/m}), F(k) = X(C(k,2) + k/m + 1/m^2); computed as ((m+1)*(phase mod 2m^3)) // 2m^3,
# phase = X(m^2 k(k-1) + 2mk + 2), which is 2m^3 F(k)/m.
import sys, random, math
from array import array

def Z(m, X, k):
    T = 2*m**3
    return ((m+1)*((X*(m*m*k*(k-1)+2*m*k+2)) % T)) // T

def factor(n):
    f = {}; d = 2
    while d*d <= n:
        while n % d == 0:
            f[d] = f.get(d, 0)+1; n //= d
        d += 1 if d == 2 else 2
    if n > 1: f[n] = f.get(n, 0)+1
    return f

def is_prime(n):
    if n < 2: return False
    for p in (2,3,5,7,11,13,17,19,23,29,31,37):
        if n % p == 0: return n == p
    d, s = n-1, 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2,3,5,7,11,13,17,19,23,29,31,37):
        x = pow(a, d, n)
        if x in (1, n-1): continue
        for _ in range(s-1):
            x = x*x % n
            if x == n-1: break
        else: return False
    return True

def roots_pp(Q, c, p, k):
    """all x mod p^k with Q x^3 = c mod p^k (lifting digit by digit; p small, or k=1 and p = 2 mod 3)."""
    if k == 1 and p > 200000:
        assert p % 3 == 2 and Q % p != 0
        a = c*pow(Q, -1, p) % p
        return [pow(a, (2*p-1)//3, p)]
    rs = [x for x in range(p) if (Q*x**3 - c) % p == 0]
    pk = p
    for _ in range(k-1):
        pk2 = pk*p
        rs = [r+t*pk for r in rs for t in range(p) if (Q*(r+t*pk)**3 - c) % pk2 == 0]
        pk = pk2
    return rs

def class_digits(m, fac, g, Q, T, want=3, seed=1):
    """digits 1<=x<m with Q x^3 = g m A +- T and gcd(x^2,m)=g (up to `want`, random CRT combinations)."""
    M = g*m
    fM = dict(fac)
    for p, e in factor(g).items(): fM[p] = fM.get(p, 0)+e
    rnd = random.Random(seed)
    out = []
    for sgn in (1, -1):
        c = sgn*T
        per = []
        for p, e in fM.items():
            per.append((p**e, roots_pp(Q, c % p**e, p, e)))
        if any(len(r) == 0 for _, r in per): continue
        tries = 0
        while len(out) < want*(1 if sgn == 1 else 2) and tries < 400:
            tries += 1
            x = 0; mod = 1
            for pe, rs in per:
                r = rnd.choice(rs)
                # CRT
                t = ((r - x) * pow(mod, -1, pe)) % pe
                x += mod*t; mod *= pe
            x %= M
            if 1 <= x < m and math.gcd(x*x, m) == g and (Q*x**3 - c) % M == 0 and x not in [o[0] for o in out]:
                out.append((x, sgn))
    return out

ROWS = {  # (g,Q,T) -> |t| (X = m B + g t)
    (3,1,9): 3, (4,1,8): 2, (4,2,16): 2, (4,1,16): 4, (7,1,49): 7, (8,1,64): 8}

def BT(m, x, g, Q, T, sgn):
    X = x**3
    # X = m B + g t with t = sgn*|t|
    t = sgn*ROWS[(g,Q,T)]
    assert (X - g*t) % m == 0
    return X, (X - g*t)//m, t

def two_part(n):
    R = 1
    while n % 2 == 0: n //= 2; R *= 2
    return R, n

def least_prime(n):
    if n == 1: return None
    d = 2 if n % 2 == 0 else 3
    while d*d <= n:
        if n % d == 0: return d
        d += 2 if d > 2 else 1
    return n

def choice(m, g, Q, T):
    """the written divisor choice of NOTES.md 'Placing the walls'. returns (D, H, mode) or ('exc', why)."""
    if g == 8 or (g == 7 and m % 2 == 1):
        return (1, m//g, 'both')
    R, U = two_part(m//g)
    if g in (3, 7):
        if U == 1: return ('exc', '%d*2^i' % g)
        p = least_prime(U)
        if R == 1 and p == U: return ('exc', '%dP' % g)
        if p <= 2000: return (p, m//(g*p), 'H')
        if R > 1: return (R, U, 'I')
        return (p, U//p, 'I')
    if g == 4:
        if R in (1, 2):
            p = least_prime(U)
            if p == U or U == 1: return ('exc', '%dP' % (4*R))
            return (R*p, U//p, 'I')
        if U in (1, 3): return ('exc', 'power')
        if U <= 255: return (R, U, 'small4')
        return (R, U, 'I')

def first_s(mode, t, Bg2, Bg, H, s0, parity=None):
    """least admissible s >= s0. Bg2 = 2B/g, Bg = B/g (None if not integral)."""
    if mode == 'I':   # s = 2k, H | t(2k-1) + 2B/g
        k0 = ((t - Bg2) * pow(2*t, -1, H)) % H
        k = k0 + (-(-(s0 - 2*k0) // (2*H)))*H
        assert 2*k >= s0 and 2*(k-H) < s0
        return 2*k
    if mode == 'H':   # s = 2k+1, H | t k + B/g
        k0 = ((-Bg) * pow(t, -1, H)) % H
        k = k0 + (-(-(s0 - 2*k0 - 1) // (2*H)))*H
        assert 2*k+1 >= s0 and 2*(k-H)+1 < s0
        return 2*k+1
    if mode == 'both':  # H | t(s-1) + 2B/g
        s1 = ((t - Bg2) * pow(t, -1, H)) % H
        s = s1 + (-(-(s0 - s1) // H))*H
        assert s >= s0 and s - H < s0
        return s

def wall_check(m, x, g, Q, T, sgn, starts):
    X, B, t = BT(m, x, g, Q, T, sgn)
    ch = choice(m, g, Q, T)
    if ch[0] == 'exc': return ('exc', ch[1])
    D, H, mode = ch
    assert m == g*D*H
    lim = 49*m  # need 500*(j - a) < 49 m for the larger position j
    fails = 0; worst = 0; nzr = 0; nsc = 0
    if mode == 'small4':
        assert B % 2 == 0 and abs(t) == 2
        capped = 0
        for a in starts:
            ok = False
            # lattice of the Lean proof: k in [a,a+H) with H | 2e(2k+2D-1) + A'
            e = t//2; Ap = B//2
            k = next(kk for kk in range(a, a+H) if (2*e*(2*kk+2*D-1)+Ap) % H == 0)
            i = -1
            while True:
                i += 1
                if i > 300000: capped += 1; ok = True; break
                l = k + H*i
                if 500*(l+2*D-a) >= lim: break
                if Z(m, X, l) == Z(m, X, l+2*D):
                    ok = True; worst = max(worst, (l+2*D-a)/m); break
            if not ok: fails += 1
        return ('small4', D, H, fails, worst, len(starts), 'capped', capped)
    Bg2 = 2*B//g; assert (2*B) % g == 0
    Bg = B//g if B % g == 0 else None
    if mode in ('H', 'both'): assert Bg is not None and D % 2 == 1
    if mode == 'both': assert H % 2 == 1
    cI, cH = 4*abs(t)+1, 2*abs(t)+1
    lam = {'I': 6*cI*D, 'H': 3*cH*D, 'both': max(6*cI*D, 3*cH*D)}[mode]
    for a in starts:
        s = first_s(mode, t, Bg2, Bg, H, 2*a + lam)
        f = 2 if s % 2 == 0 else 1
        c = 2*f*abs(t)+1
        # wall equation of Scaled.scaled: g t (s-1) + 2B = g H v, type H needs v even
        num = g*t*(s-1) + 2*B
        assert num % (g*H) == 0
        v = num // (g*H)
        if f == 1: assert v % 2 == 0 and D % 2 == 1
        assert H >= 2*(c+2)**2, (m, H, c)
        a0 = f*f*t*D
        pos = None
        if a0 % H == 0:
            nzr += 1
            k1, k2, k3 = (s-f*D)//2, (s+f*D)//2, (s+3*f*D)//2
            z1, z2, z3 = Z(m,X,k1), Z(m,X,k2), Z(m,X,k3)
            if z1 == z2: pos = (k1, k2)
            elif z2 == z3: pos = (k2, k3)
        else:
            nsc += 1
            w = a0 % H
            u = min(w, H - w)
            r = 1
            while r*u < c: r += 2
            assert r <= c and 2*r*r*u <= H
            for j in (f*r, 3*f*r):
                kl, kr = (s - j*D)//2, (s + j*D)//2
                assert kr - kl == j*D
                if Z(m,X,kl) == Z(m,X,kr): pos = (kl, kr); break
        if pos is None or pos[0] < a or 500*(pos[1]-a) >= lim:
            fails += 1
        else:
            worst = max(worst, (pos[1]-a)/m)
    return (mode, D, H, fails, worst, len(starts), nzr, nsc)

def brute(m, X, k0, n):
    """longest run of distinct Z over k0 .. k0+n-1 (exact, incremental)."""
    b = m+1; T = 2*m**3
    ph = (X*(m*m*k0*(k0-1)+2*m*k0+2)) % T
    d = (X*(2*m*m*k0+2*m)) % T
    e = (2*m*m*X) % T
    last = array('l', [-1])*b
    left = 0; best = 0; bestat = 0
    for j in range(n):
        z = (b*ph)//T
        li = last[z]
        if li >= left: left = li+1
        if j - left + 1 > best: best = j-left+1; bestat = left
        last[z] = j
        ph += d
        if ph >= T: ph -= T
        d += e
        if d >= T: d -= T
    return best, k0+bestat

if __name__ == '__main__':
    mode = sys.argv[1]
    exec(open(sys.argv[2]).read())  # the list CASES = [(label, m, fac, (g,Q,T)), ...] written by me
    rnd = random.Random(7)
    for label, m, fac, cls in CASES:
        assert m == math.prod(p**e for p, e in fac.items()) and m > 16000000 and m % 5 and m % 4 != 2, label
        for p in fac: assert is_prime(p), (label, p)
        g, Q, T = cls
        digs = class_digits(m, fac, g, Q, T, want=int(sys.argv[3]) if len(sys.argv) > 3 else 2)
        if not digs:
            print(label, m, cls, 'NO CLASS DIGIT'); sys.stdout.flush(); continue
        for x, sgn in digs:
            if mode == 'walls':
                W = (49*m)//500
                starts = [rnd.randrange(-3*m, 3*m) for _ in range(150)] + list(range(-5, 5)) + [-m, m, -2*m*m]
                print(label, m, cls, 'x=%d sgn=%+d' % (x, sgn), wall_check(m, x, g, Q, T, sgn, starts))
            else:
                n = int(float(sys.argv[4]) * m)
                for k0 in ((-n//2,) if len(sys.argv) < 6 else (rnd.randrange(-m*m, m*m), -n//2)):
                    best, at = brute(m, x**3, k0, n)
                    bar = -(-49*m//500)
                    print(label, m, cls, 'x=%d sgn=%+d' % (x, sgn), 'k0=%d n=%d longest_distinct=%d (%.5f m) at %d bar=%d %s'
                          % (k0, n, best, best/m, at, bar, 'OK' if best < bar else 'VIOLATION'))
            sys.stdout.flush()
