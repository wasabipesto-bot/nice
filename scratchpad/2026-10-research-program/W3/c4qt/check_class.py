# Tests of Theorem C (local classification of (C)) of C4-QT.md.
# E bmin bmax [mutant]: exhaustive, every valid x and every y in [0, B): (C) computed directly vs the product of
#   the local conditions; also: (S)_p and (L)_p never both hold; counts of pairs with (C) and with some (L)_p.
# R seed n: structured random pairs at many bases (high prime powers, p = 2, 3, p = 1 and 2 mod 3, e = 0, 1),
#   LOCAL test at one prime p: v_p((z+y)^3 - y^3) >= a(3s+e)  <=>  (S)_p or (L)_p.
# Mutants: 'noL' (drop (L)_p), 'k+1' (modulus p^(a-3v+1)), 'not' (t = 0 at p = 3), 'k-1' (modulus p^(a-3v-1)).
import sys, random
from common import params, factor, vp, S_local

MUT = None

def S_loc(p, a, s, e, vx, vy):
    if MUT == 'not' and p == 3:
        if 3 * vx < a * e:
            return False
        if vy is None:
            return True
        return 2 * vx + vy >= a * (s + e) and vx + 2 * vy >= a * (2 * s + e)
    return S_local(p, a, s, e, vx, vy)

def L_loc(b, p, a, s, e, x, y, vx, vy):
    if MUT == 'noL':
        return False
    if e != 1 or p % 3 != 1 or y == 0:
        return False
    if 3 * vx >= a or vy != a * s + vx:
        return False
    k = a - 3 * vx
    if MUT == 'k+1':
        k += 1
    if MUT == 'k-1':
        k -= 1
    m = p ** k
    c = pow(b // p ** a, s, m)
    xp = (x // p ** vx) % m
    yp = (y // p ** vy) % m
    u = (c * xp) % m
    return (u * u + 3 * u * yp + 3 * yp * yp) % m == 0

def exhaustive(b0, b1):
    for b in range(b0, b1 + 1):
        L, s, e = params(b)
        U, B = b ** (s + e), b ** s
        f = factor(b)
        mod = b ** (L + s)
        Bs = b ** s
        yv = [(y, {p: vp(y, p) for p in f}) for y in range(B)]
        mism = both = ncong = nlam = 0
        first = None
        for x in range(U // b, U):
            xv = {p: vp(x, p) for p in f}
            z = x * Bs
            for y, yvv in yv:
                direct = ((z + y) ** 3 - y ** 3) % mod == 0
                ok = True
                lam = False
                for p, a in f.items():
                    sl = S_loc(p, a, s, e, xv[p], yvv[p])
                    ll = L_loc(b, p, a, s, e, x, y, xv[p], yvv[p])
                    if sl and ll:
                        both += 1
                    if ll:
                        lam = True
                    if not (sl or ll):
                        ok = False
                if ok != direct:
                    mism += 1
                    if first is None:
                        first = (x, y, direct, ok)
                if direct:
                    ncong += 1
                    if lam:
                        nlam += 1
        print('b=%d s=%d e=%d primes=%s: pairs=%d cong=%d with-(L)=%d mismatches=%d first=%s (S)&(L) both=%d'
              % (b, s, e, f, (U - U // b) * B, ncong, nlam, mism, first, both), flush=True)

def hensel_roots(p, k):
    m = p ** k
    if m > 3 * 10 ** 6:
        return None
    return [r for r in range(m) if (r * r + 3 * r + 3) % m == 0]

def rand_test(seed, n):
    rng = random.Random(seed)
    bases = list(range(7, 200)) + [2 * 7 ** 2, 2 * 7 ** 3, 2 * 7 ** 4, 3 * 7 ** 4, 2 * 13 ** 2, 2 * 13 ** 3,
             4 * 19 ** 2, 2 * 3 ** 5, 2 * 3 ** 6, 5 * 3 ** 4, 2 ** 9, 3 * 2 ** 8, 5 * 2 ** 7, 7 * 2 ** 6,
             2 * 5 ** 4, 3 * 11 ** 3, 6 * 31 ** 2, 2 * 7 ** 5, 10 * 7 ** 4, 7 * 13 * 19 * 2, 3 * 7 * 13]
    tot = mism = hitsL = hitsS = 0
    first = None
    for b in bases:
        L, s, e = params(b)
        if s < 1:
            continue
        U, B = b ** (s + e), b ** s
        f = factor(b)
        N = None
        for p, a in f.items():
            N = a * (3 * s + e)
            roots = hensel_roots(p, a) if (p % 3 == 1) else None
            for _ in range(n):
                # valuations near the thresholds
                vx = rng.choice([0, 0, 1, 2, rng.randrange(0, a + 1), rng.randrange(0, a * (s + e) + 1)])
                mode = rng.randrange(4)
                if mode == 0:
                    vy = a * s + vx
                elif mode == 1:
                    vy = None
                else:
                    vy = rng.randrange(0, a * (2 * s + e) + 2)
                if p ** vx >= U:
                    continue
                lo = -(-(U // b) // p ** vx)
                hi = U // p ** vx
                if lo >= hi:
                    continue
                X1 = rng.randrange(max(lo, 1), hi)
                if vy is not None and p ** vy >= B:
                    vy = None
                Y1 = 0
                if vy is not None:
                    Y1 = rng.randrange(1, max(2, B // p ** vy))
                    while Y1 % p == 0:
                        Y1 = rng.randrange(1, max(2, B // p ** vy))
                    if Y1 * p ** vy >= B:
                        vy = None
                # aim at the lambda class when possible
                if vy is not None and roots and e == 1 and 3 * vx < a and vy == a * s + vx and rng.random() < 0.7:
                    k = a - 3 * vx
                    m = p ** k
                    c = pow(b // p ** a, s, m)
                    lam = rng.choice([r for r in roots]) % m
                    target = (lam * Y1 * pow(c, -1, m)) % m
                    X1 = X1 - (X1 % m) + target
                    if X1 < lo:
                        X1 += m
                    if X1 >= hi:
                        X1 -= m
                    if X1 < max(lo, 1):
                        continue
                while X1 % p == 0 and vx < a * (s + e):
                    X1 += 1
                x = X1 * p ** vx
                y = 0 if vy is None else Y1 * p ** vy
                if not (U // b <= x < U and 0 <= y < B):
                    continue
                z = x * B
                d = (z + y) ** 3 - y ** 3
                direct = vp(d, p) is None or vp(d, p) >= N
                xv, yvv = vp(x, p), vp(y, p)
                sl = S_loc(p, a, s, e, xv, yvv)
                ll = L_loc(b, p, a, s, e, x, y, xv, yvv)
                tot += 1
                hitsL += ll
                hitsS += sl
                if (sl or ll) != direct or (sl and ll):
                    mism += 1
                    if first is None:
                        first = (b, p, x, y, direct, sl, ll)
    print('random local test seed=%d: %d pairs, (S) true %d, (L) true %d, mismatches %d, first %s'
          % (seed, tot, hitsS, hitsL, mism, first), flush=True)

def targeted(seed, n):
    """(L)_p with v(x) = xi >= 0, 3 xi < a, at split primes with a = v_p(b) up to 5 and e = 1: pairs placed on the
    class of a root and pairs placed one step off; LOCAL test as in rand_test."""
    rng = random.Random(seed)
    tot = mism = hitsL = 0
    first = None
    for b in [14, 26, 35, 2 * 49 + 0 * 1, 2 * 7 ** 4, 3 * 7 ** 4, 2 * 7 ** 5, 5 * 7 ** 4, 2 * 13 ** 4, 4 * 7 ** 4, 6 * 7 ** 4,
              3 * 13 ** 4, 10 * 13 ** 2, 2 * 7 ** 3, 3 * 7 ** 3, 4 * 7 ** 3, 2 * 7 * 13]:
        L, s, e = params(b)
        if e != 1:
            continue
        f = factor(b)
        U, B = b ** (s + e), b ** s
        for p, a in f.items():
            if p % 3 != 1:
                continue
            N = a * (3 * s + e)
            for vx in range(0, (a + 2) // 3):
                if 3 * vx >= a:
                    continue
                k = a - 3 * vx
                m = p ** k
                roots = [r for r in range(m) if (r * r + 3 * r + 3) % m == 0]
                c = pow(b // p ** a, s, m)
                vy = a * s + vx
                if p ** vy >= B:
                    continue
                for _ in range(n):
                    Y1 = rng.randrange(1, B // p ** vy)
                    if Y1 % p == 0 or Y1 * p ** vy >= B:
                        continue
                    lam = rng.choice(roots)
                    target = (lam * Y1 * pow(c, -1, m)) % m
                    off = rng.choice([0, 0, 1, p ** (k - 1)])
                    target = (target + off) % m
                    lo = -(-(U // b) // p ** vx)
                    hi = U // p ** vx
                    X1 = rng.randrange(lo, hi)
                    X1 = X1 - (X1 % m) + target
                    if X1 < lo:
                        X1 += m
                    if X1 >= hi or X1 % p == 0:
                        continue
                    x, y = X1 * p ** vx, Y1 * p ** vy
                    d = (x * B + y) ** 3 - y ** 3
                    direct = d % (p ** N) == 0
                    sl = S_loc(p, a, s, e, vx, vy)  # exact valuations: p does not divide X1, Y1
                    ll = L_loc(b, p, a, s, e, x, y, vx, vy)
                    tot += 1
                    hitsL += ll
                    if (sl or ll) != direct or (sl and ll):
                        mism += 1
                        if first is None:
                            first = (b, p, vx, x % 10 ** 6, y % 10 ** 6, direct, sl, ll)
    print('targeted (L) test seed=%d: %d pairs, (L) true %d, mismatches %d, first %s' % (seed, tot, hitsL, mism, first), flush=True)

if __name__ == '__main__':
    if len(sys.argv) > 4:
        MUT = sys.argv[4]
    if sys.argv[1] == 'T':
        targeted(int(sys.argv[2]), int(sys.argv[3]))
    elif sys.argv[1] == 'E':
        if len(sys.argv) > 4:
            MUT = sys.argv[4]
        exhaustive(int(sys.argv[2]), int(sys.argv[3]))
    else:
        rand_test(int(sys.argv[2]), int(sys.argv[3]))
