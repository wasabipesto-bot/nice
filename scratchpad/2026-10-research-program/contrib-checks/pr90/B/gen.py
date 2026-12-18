# Generator of non-unit test digits, referee B of PR 90.  Python stdlib only.
# Usage: python3 -I gen.py SET SEED NRAND > jobs.txt   (SET = a | b).  Output lines: "m x 0 TAG".
import sys, random
from math import gcd
CLASSES = {(3,1,3),(4,1,2),(4,1,4),(4,2,4),(7,1,7),(8,1,8),(9,1,3),(9,1,6),(9,2,3),(9,2,6),(9,3,3)}

def factor(n):
    f = {}; p = 2
    while p * p <= n:
        while n % p == 0: f[p] = f.get(p, 0) + 1; n //= p
        p += 1 if p == 2 else 2
    if n > 1: f[n] = f.get(n, 0) + 1
    return f

def isprime(n):
    if n < 2: return False
    for p in (2,3,5,7,11,13,17,19,23,29,31,37):
        if n % p == 0: return n == p
    d = n - 1; s = 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2,3,5,7,11,13,17,19,23,29,31,37):
        x = pow(a, d, n)
        if x in (1, n - 1): continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1: break
        else: return False
    return True

def classof(m, x):
    """return (g, list of (Q, tau, primitive)) for Q<=6 with |tau| <= 12 g, and whether in the eleven classes"""
    g = gcd(m, x * x); N = g * m; X = x ** 3; rel = []; inside = False
    for Q in range(1, 7):
        r = (Q * X) % N
        if r > N // 2: r -= N
        if r != 0 and abs(r) <= 12 * g:
            A = (Q * X - r) // N; prim = gcd(A, Q) == 1
            rel.append((Q, r, prim))
            if prim and r % g == 0 and (g, Q, abs(r) // g) in CLASSES: inside = True
    return g, rel, inside

def roots_pe(Q, tau, p, e, cap=60):
    """solutions x mod p^e of Q x^3 = tau (mod p^e); random subset of at most cap per level"""
    if p > 2000:
        assert e == 1
        if Q % p == 0: return [x for x in []]
        a = tau * pow(Q, -1, p) % p
        if a == 0: return [0]
        if p % 3 == 2: return [pow(a, (2 * p - 1) // 3, p)]
        t = (p - 1) // 3
        if t % 3 == 0: return None  # 9 | p-1: not handled (such P are not chosen)
        if pow(a, t, p) != 1: return []
        k = (t + 1) // 3 if t % 3 == 2 else (2 * t + 1) // 3
        r = pow(a, k, p); assert r ** 3 % p == a
        z = 2
        while pow(z, t, p) == 1: z += 1
        w = pow(z, t, p)
        return [r, r * w % p, r * w * w % p]
    sols = [x for x in range(p) if (Q * x ** 3 - tau) % p == 0]; pk = p
    for _ in range(e - 1):
        nxt = []
        for s in sols:
            for d in range(p):
                y = s + d * pk
                if (Q * y ** 3 - tau) % (pk * p) == 0: nxt.append(y)
        pk *= p
        if len(nxt) > cap: nxt = random.sample(nxt, cap)
        sols = nxt
        if not sols: break
    return sols

def solve(Q, tau, N, fac, ncomb=12):
    parts = []
    for p, e in fac.items():
        s = roots_pe(Q, tau, p, e)
        if not s: return []
        parts.append((p ** e, s))
    out = set()
    for _ in range(ncomb):
        x = 0; mod = 1
        for pe, s in parts:
            r = random.choice(s)
            # CRT
            x = x + mod * ((r - x) * pow(mod, -1, pe) % pe); mod *= pe
        out.add(x % N)
    return sorted(out)

def admissible(m): return m % 5 != 0 and m % 4 != 2

def primes_near(n, cond, k=1):
    out = []; c = n
    while len(out) < k:
        if isprime(c) and cond(c): out.append(c)
        c += 1
    return out

def okP(p): return p % 9 != 1 and p % 5 != 0

def moduli(S):
    L = []
    if S == 'a':
        L += [(2**30, 'pow2'), (3**19, 'pow3'), (7**11, 'pow7'), (2**10*3**13, 'smooth23'), (2**20*3**7, 'smooth23'),
              (2**10*3**6*7**4, 'smooth237'), (7*3*2**26, '7.2^i.3'), (7*3*2**28, '7.2^i.3'), (2**33, 'pow2'),
              (3**20, 'pow3'), (2**4*3**4*7**3*13**2, 'smooth'), (2**2 * 3**12 * 7 * 13, 'smooth')]
        for G, tag, size in [(3,'3P',1.1e9),(4,'4P',1.3e9),(8,'8P',2.1e9),(9,'9P',1.5e9),(7,'7P',1.2e9),(16,'16P',1.0e9),
                             (27,'27P',2.6e9),(12,'4.P.3',1.7e9),(56,'8.P.7',1.9e9),(36,'9.P.4',1.4e9),(63,'9.P.7',2.2e9),
                             (84,'4.3.7.P',3.3e9),(28,'4.P.7',1.05e9),(24,'8.P.3',1.15e9),(72,'9.8.P',2.7e9),
                             (4,'4P',7.9e9),(9,'9P',9.6e9),(3*13,'3.P.13',1.3e9),(4*11,'4.P.11',1.6e9),(49*4,'49.4.P',1.25e9)]:
            for P in primes_near(int(size / G), okP, 1):
                L.append((G * P, tag))
        # G P q with q prime ~ 1000
        for G in (3, 4, 8, 9):
            q = primes_near(1000 + 37 * G, okP, 1)[0]
            P = primes_near(int(1.4e9 / (G * q)), okP, 1)[0]
            L.append((G * q * P, '%d.P.q' % G))
    else:
        for size in (1.2e7, 4.5e7, 1.7e8, 6.1e8):
            for G, tag in [(3,'3P'),(4,'4P'),(8,'8P'),(9,'9P'),(7,'7P'),(12,'4.P.3'),(36,'9.P.4'),(27,'27P'),(56,'8.P.7')]:
                P = primes_near(int(size / G), okP, 1)[0]; L.append((G * P, tag))
        L += [(2**24, 'pow2'), (2**27, 'pow2'), (3**15, 'pow3'), (3**17, 'pow3'), (7**9, 'pow7'), (7*3*2**20, '7.2^i.3'),
              (7*3*2**24, '7.2^i.3'), (2**8*3**9, 'smooth23'), (2**12*3**10, 'smooth23'), (2**6*3**4*7**3, 'smooth237')]
    return [(m, t) for (m, t) in L if admissible(m)]

def main():
    global CLS
    CLS = open('class_%s.txt' % sys.argv[1], 'w')
    S = sys.argv[1]; random.seed(int(sys.argv[2])); NR = int(sys.argv[3])
    seen = set()
    def emit(m, x, tag):
        if not (1 <= x < m) or (m, x) in seen: return
        g, rel, inside = classof(m, x)
        if g == 1 or inside: return
        seen.add((m, x)); print(m, x, 0, tag)
    for m, mt in moduli(S):
        fac = factor(m)
        divs = [1]
        for p, e in fac.items(): divs = [d * p ** k for d in divs for k in range(e + 1)]
        gs = [g for g in divs if 2 <= g <= 81]
        classdig = []
        for g in gs:
            N = g * m; facN = factor_from(fac, g)
            TR = 40 * g if g <= 9 else 12 * g
            for Q in range(1, 9):
                for tau in range(-TR, TR + 1):
                    if tau == 0: continue
                    for x in solve(Q, tau, N, facN, 12):
                        if x < m and gcd(m, x * x) == g:
                            gg, rel, inside = classof(m, x)
                            if inside: classdig.append(x)
                            else: emit(m, x, '%s:rel:g%d:Q%d:tau%d' % (mt, g, Q, tau))
        cl = sorted(set(classdig)); random.shuffle(cl)
        for x in cl[:4]:
            g0, rel0, _ = classof(m, x)
            sys.stdout.flush(); CLS.write('%d %d %d class:%s:g%d:%s\n' % (m, x, -(-m // 10), mt, g0, ','.join('Q%dt%d%s' % (q, r, '' if p else 'np') for q, r, p in rel0)))
        for x in classdig[:400]:
            for c in range(-8, 9):
                emit(m, x + c, '%s:adj' % mt)
            for g2 in gs[:6]:
                emit(m, x + m // g2, '%s:adjshift' % mt); emit(m, x - m // g2, '%s:adjshift' % mt)
        for gp in divs:
            if gp < 2 or gp > 400: continue
            for a in range(1, min(gp, 12)):
                for c in range(-40, 41):
                    emit(m, a * (m // gp) + c, '%s:frac' % mt)
        for _ in range(NR):
            x = random.randrange(1, m)
            emit(m, x, '%s:rand' % mt)
        sys.stderr.write('%d %s %d\n' % (m, mt, len(seen)))

def factor_from(fac, g):
    f = dict(fac)
    for p, e in factor(g).items(): f[p] = f.get(p, 0) + e
    return f

if __name__ == '__main__':
    main()
