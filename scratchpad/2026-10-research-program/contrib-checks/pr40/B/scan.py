# Usage: scan.py DIR mode P [args]
#  mode known: reproduce the known values K(m-2)=(P+13)/2 (P=30011) and J(85020)=10671 (P=42509)
#  mode full P: all digits 1..m-1; report top ends by parity and whether each lies in the candidate classes
#  mode cand P qmax tmax: digits x with |[q x^3]_{2P}| <= tmax for some 1<=q<=qmax (all 4 lifts), plus fixed digits
import sys, time
sys.path.insert(0, sys.argv[1]); from ends import J, K
mode = sys.argv[2]
def isprime(n):
    if n < 2: return False
    i = 2
    while i * i <= n:
        if n % i == 0: return False
        i += 1
    return True
def cls(x, P, qmax=8, tmax=220):
    best = None
    for q in range(1, qmax + 1):
        r = q * x**3 % (2*P)
        if r > P: r -= 2*P
        if abs(r) <= tmax and (best is None or (q, abs(r)) < best[:2]): best = (q, abs(r), r)
    if best is None: return '-'
    q, _, r = best
    full = q * x**3 % (4*P)
    if full > 2*P: full -= 4*P
    return 'q=%d,[qx3]_2P=%d,[qx3]_4P=%d' % (q, r, full)
if mode == 'known':
    P = 30011; m = 4*P; print('P=30011 K(m-2) =', K(m-2, m), 'expect', (P+13)//2)
    P = 42509; m = 4*P; print('P=42509 J(85020) =', J(85020, m), 'expect 10671')
elif mode == 'full':
    P = int(sys.argv[3]); m = 4*P; assert isprime(P)
    rows = []
    for x in range(1, m):
        rows.append((J(x, m), K(x, m), x))
    for par in (0, 1):
        sub = [r for r in rows if r[2] % 2 == par]
        top = sorted(sub, key=lambda r: -max(r[0], r[1]))[:12]
        print('P=%d %s digits: top ends (J, K, x, class):' % (P, 'even' if par == 0 else 'odd'))
        for j, k, x in top: print('   J=%d K=%d x=%d end/P=%.4f %s' % (j, k, x, max(j, k)/P, cls(x, P)))
        nc = [max(r[0], r[1]) for r in sub if cls(r[2], P) == '-']
        print('   largest end among digits outside the candidate classes (q<=8,|.|<=220):', max(nc) if nc else None,
              ' /P = %.4f' % (max(nc)/P if nc else 0))
else:
    P = int(sys.argv[3]); qmax = int(sys.argv[4]); tmax = int(sys.argv[5]); m = 4*P
    print('P =', P, 'prime:', isprime(P), 'P mod 3 =', P % 3, 'bars: even', P/2 + 140, 'odd', 3*P/10 - 150)
    t0 = time.time()
    targets = set()
    for q in range(1, qmax + 1):
        qi = pow(q, -1, P)
        for t in range(-tmax, tmax + 1): targets.add(t * qi % P)
    roots = [r for r in range(1, P) if r*r % P * r % P in targets]
    cands = set()
    for r in roots:
        for k in range(4):
            x = r + k*P
            if 1 <= x < m and cls(x, P, qmax, tmax) != '-': cands.add(x)
    for x in (1, 2, 3, m-3, m-2, m-1, 2*P-2, 2*P+2): cands.add(x)
    print('candidates:', len(cands), 'found in %.1fs' % (time.time() - t0))
    res = []
    for x in sorted(cands):
        res.append((J(x, m), K(x, m), x))
    for par in (0, 1):
        sub = sorted([r for r in res if r[2] % 2 == par], key=lambda r: -max(r[0], r[1]))[:15]
        print('%s digits, top 15 by max end:' % ('even' if par == 0 else 'odd'))
        for j, k, x in sub:
            bar = P/2 + 140 if par == 0 else 3*P/10 - 150
            print('   x=%d J=%d K=%d  end/P=%.5f  margin to bar=%.1f  %s' % (x, j, k, max(j, k)/P, bar - max(j, k), cls(x, P)))
    for x in (1, 3, m-3, m-1, m-2, 2*P-2, 2*P+2):
        j, k, _ = next(r for r in res if r[2] == x); print('fixed x=%d: J=%d K=%d' % (x, j, k))
    print('time %.1fs' % (time.time() - t0))
