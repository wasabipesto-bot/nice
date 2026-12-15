# PR 34 referee A: exact ends J, K of digits of base b = 4P+1 (my own code, standard library only).
# Usage: python3 -I ends.py <mode> ...
import sys, random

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

# ---- digit generators (formulas), validated against direct big-integer digits below ----
def low_sq(x, m):            # digits k = 0,1,2,... of the b-adic x^2/m^2
    b = m+1; s = x*x % m; q2 = x*x // m
    k = 0
    while True:
        if k == 0: yield (x*x) % b
        else:
            N = ((k+1)*s - q2 - 1) % m
            y = N + (1 if N >= s else 0)
            if k == 1 and (x*x) % b == 0: y = (y+1) % b
            yield y
        k += 1

def high_sq(x, m):           # digits j = 1,2,... after the point of (x/m)^2
    s = x*x % m; q2 = x*x // m; j = 1
    while True:
        N = (q2 + (j-1)*s) % m
        yield N + (1 if N + s >= m else 0)
        j += 1

def cube_D(x, m, k0, step):   # D(k0), D(k0+step), ... with D(k) = floor(b{F(k)/m}), F/m = X(C(k)m^2+km+1)/m^3
    b = m+1; X = x**3; M3 = m**3
    k = k0
    N = (X*((k*(k-1)//2)*m*m + k*m + 1)) % M3
    while True:
        yield (b*N) // M3
        if step == 1:
            N = (N + X*(k*m*m + m)) % M3; k += 1
        else:   # step -1: C(k-1) = C(k) - (k-1)
            N = (N - X*((k-1)*m*m + m)) % M3; k -= 1

def validate(x, m, K=120):
    b = m+1; X = x**3
    # direct b-adic: x^2/m^2 mod b^K and -x^3/m^3 mod b^K
    BK = b**K
    lo2 = x*x*pow(m*m, -1, BK) % BK
    lo3 = (-X)*pow(m**3, -1, BK) % BK
    g = low_sq(x, m); c = cube_D(x, m, -1, -1)
    for j in range(K):
        assert next(g) == (lo2 // b**j) % b, ('low sq', x, m, j)
        assert next(c) == (lo3 // b**j) % b, ('low cube', x, m, j)
    g = high_sq(x, m); c = cube_D(x, m, 0, 1)
    for j in range(1, K):
        assert next(g) == (x*x*b**j // (m*m)) % b, ('high sq', x, m, j)
        assert next(c) == (X*b**j // m**3) % b, ('high cube', x, m, j)

def J_end(x, m, cap, seen):
    """largest v <= cap with low digits 0..v-1 of x^2/m^2 and -x^3/m^3 2v distinct (seen: bytearray(b), zeroed)."""
    g = low_sq(x, m); c = cube_D(x, m, -1, -1); used = []
    v = 0; ok = True
    while v < cap:
        a = next(g); d = next(c)
        if a == d or seen[a] or seen[d]: break
        seen[a] = 1; seen[d] = 1; used.append(a); used.append(d); v += 1
    for u in used: seen[u] = 0
    return v

def K_end(x, m, cap, seen):
    """largest u <= cap with forced square digits z2+1..u-3 and cube digits z3+1..u-4 distinct; K >= 7."""
    b = m+1; X = x**3
    z2 = 0
    while (x*x*b**(z2+1) // (m*m)) % b == 0: z2 += 1
    z3 = 0
    while (X*b**(z3+1) // m**3) % b == 0: z3 += 1
    g = high_sq(x, m); c = cube_D(x, m, 0, 1)
    sq = [next(g) for _ in range(z2)]  # skip digits 1..z2
    cu = [next(c) for _ in range(z3)]
    used = []; u = 0
    # u increases: square digits up to u-3, cube digits up to u-4
    nsq = z2; ncu = z3   # last digit index included
    best = 0
    u = max(z2+3, z3+4)
    # include digits for this starting u
    def add(vv):
        if seen[vv]: return False
        seen[vv] = 1; used.append(vv); return True
    okk = True
    while nsq < u-3:
        nsq += 1
        if not add(next(g)): okk = False; break
    while okk and ncu < u-4:
        ncu += 1
        if not add(next(c)): okk = False; break
    if okk:
        best = u
        while u < cap:
            u += 1
            if not add(next(g)): break
            nsq += 1
            if not add(next(c)): break
            ncu += 1
            best = u
    for vv in used: seen[vv] = 0
    return max(best, 7)

if __name__ == '__main__':
    mode = sys.argv[1]
    if mode == 'validate':
        random.seed(1)
        for P in (10007, 36000007):
            m = 4*P
            for x in [1, 2, m-1, m-2, 2*P-2, 2*P+2] + [random.randrange(1, m) for _ in range(6)]:
                validate(x, m, 60 if P > 10**6 else 120)
        print('validate ok')
    elif mode == 'all':      # every digit of base 4P+1
        P = int(sys.argv[2]); assert is_prime(P); m = 4*P; b = m+1; L = -(-b//5)
        seen = bytearray(b + 1)
        Js = [0]*(m+1); Ks = [0]*(m+1)
        for x in range(1, m):
            Js[x] = J_end(x, m, L-1, seen); Ks[x] = K_end(x, m, L-1, seen)
        Js[0] = 0; Ks[m] = 2; Js[m] = J_end(m, m, L-1, seen) if False else 1
        ev = max(max(Js[x], Ks[x]) for x in range(2, m, 2)); od = max(max(Js[x], Ks[x]) for x in range(1, m, 2))
        xe = max(range(2, m, 2), key=lambda x: max(Js[x], Ks[x])); xo = max(range(1, m, 2), key=lambda x: max(Js[x], Ks[x]))
        print(f'P={P} m={m} L={L} even max end {ev} at x={xe} (J,K)=({Js[xe]},{Ks[xe]}) bar P/2+140={P/2+140}')
        print(f'  odd max end {od} at x={xo} (J,K)=({Js[xo]},{Ks[xo]}) bar 3P/10-150={3*P/10-150}  [bars not claimed at this P]')
        # end-passing pairs K(a)+J(c) >= L, a != c, a in 1..m, c in 0..m
        topK = sorted(range(1, m+1), key=lambda a: -Ks[a])[:200]; topJ = sorted(range(0, m+1), key=lambda c: -Js[c])[:200]
        pairs = [(a, c) for a in topK for c in topJ if a != c and Ks[a] + Js[c] >= L]
        print(f'  end-passing pairs (from top-200 lists): {len(pairs)}; parities:', sorted(set((a % 2, c % 2) for a, c in pairs)))
        for a, c in pairs[:6]: print(f'    a={a} K={Ks[a]} c={c} J={Js[c]} sum={Ks[a]+Js[c]} gcd(a^2,m)={__import__("math").gcd(a*a,m)} a^3 mod 4m={pow(a,3,4*m)} c^3 mod 4m={pow(c,3,4*m)}')
    elif mode == 'digits':   # selected digits of a large base
        P = int(sys.argv[2]); assert is_prime(P); m = 4*P; b = m+1; L = -(-b//5)
        seen = bytearray(b + 1)
        xs = [int(t) for t in sys.argv[3].split(',')]
        for x in xs:
            J = J_end(x, m, L-1, seen); K = K_end(x, m, L-1, seen)
            bar = P/2 + 140 if x % 2 == 0 else 3*P/10 - 150
            print(f'P={P} x={x} parity={x%2} J={J} K={K} bar={bar} below={max(J,K) < bar}', flush=True)
