# Referee B, PR 42: exact ends J(x), K(x) of [C12] (definitions in XII-2 PROOF.md 0), own code, stdlib only.
# J: low digits of the b-adic numbers x^2/m^2 and -x^3/m^3 (digit d = N*Q^{-1} mod b, N <- (N - dQ)/b).
# K: long-division digits after the point of x^2/m^2 and x^3/m^3; forced digits z2+1..u-3 and z3+1..u-4.
# Usage:
#   ends.py validate                         (four known ends from XII-14 kt_E.0.out, computed by bridge.c)
#   ends.py classes P seed nrand qmax tmax taumax   (critical classes of base 7P+1 + nrand random digits)
#   ends.py all P                            (every digit; only for small P)
import sys, random, time
ODDTAU = 30

def J_end(x, m, cap):
    b = m + 1
    Q2, Q3 = m*m, m**3
    i2, i3 = pow(Q2, -1, b), pow(Q3, -1, b)
    N2, N3 = x*x, -x**3
    seen = set(); v = 0
    while v < cap:
        d2 = (N2 * i2) % b; N2 = (N2 - d2*Q2)//b
        d3 = (N3 * i3) % b; N3 = (N3 - d3*Q3)//b
        if d2 == d3 or d2 in seen or d3 in seen: return v
        seen.add(d2); seen.add(d3); v += 1
    return v

def K_end(x, m, cap):
    b = m + 1
    Q2, Q3 = m*m, m**3
    r2, r3 = x*x, x**3
    def gen(r, Q):
        while True:
            r *= b; d, r = divmod(r, Q); yield d
    g2, g3 = gen(r2, Q2), gen(r3, Q3)
    S = []; C = []
    # leading zeros
    while True:
        d = next(g2); S.append(d)
        if d: break
    z2 = len(S) - 1
    while True:
        d = next(g3); C.append(d)
        if d: break
    z3 = len(C) - 1
    assert z3 <= 2, (x, m, z3)
    def sq(j):   # square digit j (1-indexed)
        while len(S) < j: S.append(next(g2))
        return S[j-1]
    def cu(j):
        while len(C) < j: C.append(next(g3))
        return C[j-1]
    # Instead of storing all digits, stream: digits are consumed in increasing j.
    seen = set()
    u = 0; K = None
    js, jc = z2 + 1, z3 + 1      # next forced digit indices
    u = 1
    while True:
        # forced set at u: squares z2+1..u-3, cubes z3+1..u-4. Move from u-1 to u.
        if u > cap: return cap
        dup = False
        if u - 3 >= js:
            d = sq(js) if js <= len(S) else None
            if d is None:
                d = next(g2); S.append(d)
            js += 1
            if d in seen: dup = True
            seen.add(d)
        if not dup and u - 4 >= jc:
            d = cu(jc) if jc <= len(C) else None
            if d is None:
                d = next(g3); C.append(d)
            jc += 1
            if d in seen: dup = True
            seen.add(d)
        if dup: return max(7, u - 1)
        u += 1

def ends(x, m):
    L = -(-(m + 1)//5)
    return J_end(x, m, L - 1), K_end(x, m, L - 1)

def isprime(n):
    if n < 2: return False
    for p in (2,3,5,7,11,13,17,19,23,29,31,37):
        if n % p == 0: return n == p
    d, s = n-1, 0
    while d % 2 == 0: d//=2; s+=1
    for a in (2,3,5,7,11,13,17,19,23,29,31,37):
        x = pow(a,d,n)
        if x in (1,n-1): continue
        for _ in range(s-1):
            x = x*x % n
            if x == n-1: break
        else: return False
    return True

def cuberoots(c, p):
    """all y in [0,p) with y^3 = c mod p, p prime > 3."""
    c %= p
    if c == 0: return [0]
    if p % 3 == 2:
        return [pow(c, (2*p - 1)//3, p)]
    if pow(c, (p-1)//3, p) != 1: return []
    s, t = 0, p - 1
    while t % 3 == 0: t //= 3; s += 1
    # non-cube rho
    rho = 2
    while pow(rho, (p-1)//3, p) == 1: rho += 1
    g = pow(rho, t, p)          # generator of the 3^s subgroup
    u = pow(3, -1, t) if t > 1 else 0
    x0 = pow(c, u, p)
    e = pow(c, (3*u - 1) % (p-1), p)   # x0^3 = c * e, e in 3^s subgroup
    # discrete log of e base g, base-3 digits
    k = 0; gi = pow(g, -1, p); order = 3**s
    w = pow(g, 3**(s-1), p)     # element of order 3
    for i in range(s):
        h = pow(e * pow(gi, k, p) % p, 3**(s-1-i), p)
        dig = 0 if h == 1 else (1 if h == w else 2)
        assert h in (1, w, w*w % p)
        k += dig * 3**i
    assert k % 3 == 0
    z = pow(gi, k//3, p)        # z^3 = e^{-1}
    y = x0 * z % p
    assert pow(y, 3, p) == c
    om = pow(g, 3**(s-1), p)
    return sorted({y, y*om % p, y*om*om % p})

def crt7(a7, aP, P):
    # x = a7 mod 7, x = aP mod P
    return (a7 * P * pow(P, -1, 7) + aP * 7 * pow(7, -1, P)) % (7*P)

def class_digits(P, qmax, tmax, taumax):
    m = 7*P; out = []
    # 7 | x: x = 7y, Y = x^3/49 = 7 y^3; q Y = t mod P  <=>  y^3 = t/(7q) mod P
    for q in range(1, qmax+1):
        for t in range(-tmax, tmax+1):
            if t == 0: continue
            c = t * pow(7*q, -1, P) % P
            for y in cuberoots(c, P):
                if y: out.append((7*y, 'sev', q, t))
    # 7 does not divide x: q x^3 = tau mod m, q even (the classes left to S7 3), tau odd small
    for q in range(1, qmax+1):
        rng_t = range(-taumax, taumax+1, 2) if q % 2 == 0 else range(-ODDTAU, ODDTAU+1)
        for tau in rng_t:
            if q == 7 or tau == 0 or (q % 2 == 1 and __import__('math').gcd(q, tau) > 1): continue
            c7 = tau * pow(q, -1, 7) % 7
            if c7 not in (1, 6): continue
            r7 = [a for a in range(1, 7) if pow(a, 3, 7) == c7]
            cP = tau * pow(q, -1, P) % P
            for yP in cuberoots(cP, P):
                for a7 in r7:
                    x = crt7(a7, yP, P)
                    if x: out.append((x, 'unit', q, tau))
    return out

def main():
    mode = sys.argv[1]
    if mode == 'validate':
        for b, x, which, want in [(9175608, 2769445, 'K', 560667), (6300067, 2743917, 'J', 260217),
                                  (6300067, 5575518, 'K', 487559), (3200036, 2294625, 'K', 184673)]:
            m = b - 1; L = -(-b//5)
            t0 = time.time()
            got = J_end(x, m, L-1) if which == 'J' else K_end(x, m, L-1)
            print(f"validate b={b} x={x} {which}: got {got} want {want} {'OK' if got == want else 'MISMATCH'} ({time.time()-t0:.1f}s)", flush=True)
    elif mode == 'all':
        P = int(sys.argv[2]); m = 7*P; L = -(-(m+1)//5)
        mx = (0, 0, 0)
        for x in range(1, m):
            J, K = J_end(x, m, L-1), K_end(x, m, L-1)
            if max(J, K) > mx[0]: mx = (max(J, K), x, 'J' if J >= K else 'K')
            if 10*J >= m or 10*K >= m: print("BAR", P, x, J, K)
        print(f"all P={P} m={m}: max end {mx[0]} = {mx[0]/m:.4f} m at x={mx[1]} ({mx[2]})", flush=True)
    elif mode == 'classes':
        P, seed, nrand, qmax, tmax, taumax = map(int, sys.argv[2:8])
        assert isprime(P)
        m = 7*P; L = -(-(m+1)//5)
        digs = class_digits(P, qmax, tmax, taumax)
        rng = random.Random(seed)
        digs += [(rng.randrange(1, m), 'rand', 0, 0) for _ in range(nrand)]
        print(f"P={P} m={m} bar m/10={m/10:.0f} digits={len(digs)}", flush=True)
        best = {}
        t0 = time.time()
        for x, kind, q, t in digs:
            J, K = ends(x, m)
            e = max(J, K)
            flag = ' >= m/10 !!!' if 10*J >= m or 10*K >= m else ''
            if e > 0.01*m or flag:
                print(f"  {kind} q={q} t={t} x={x} J={J} ({J/m:.4f}m) K={K} ({K/m:.4f}m){flag}", flush=True)
            key = (kind, 'odd' if q % 2 else 'even')
            if e > best.get(key, (0,))[0]: best[key] = (e, x, q, t)
        for k, v in sorted(best.items()):
            print(f"  max {k}: {v[0]} = {v[0]/m:.4f} m (x={v[1]}, q={v[2]}, t={v[3]})")
        print(f"  done in {time.time()-t0:.0f}s", flush=True)

if __name__ == '__main__':
    main()
