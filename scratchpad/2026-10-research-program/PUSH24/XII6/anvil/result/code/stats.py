"""Statistics over the run's lines (own code).  python3 -I stats.py RUNDIR OUTPREFIX
(1) end-passing pairs by shape of m = b - 1 (G = m / largest prime factor P; is G in {3,4,6,8,9}?); every exception;
(2) E lines (ends >= h = ceil(L/2) >= ceil(m/10)) by class (g; Q; |tau|) and against the table of Theorem L
    (XII16/PROOF.md section 6) plus Theorem L+'s additions; every digit outside;
(3) bases with E/P lines whose S line says no pass 2, and the reverse."""
import sys, os, gzip, math, collections
d, pre = sys.argv[1], sys.argv[2]
SP = [p for p in range(2, 4001) if all(p % q for q in range(2, int(p ** .5) + 1))]
def isprime(n):
    if n < 2: return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0: return n == p
    dd, s = n - 1, 0
    while dd % 2 == 0: dd //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        x = pow(a, dd, n)
        if x in (1, n - 1): continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1: break
        else: return False
    return True
fcache = {}
def factor(m):
    if m in fcache: return fcache[m]
    f = {}; r = m
    for p in SP:
        if p * p > r: break
        if isprime(r): break
        while r % p == 0: f[p] = f.get(p, 0) + 1; r //= p
    if r > 1: f[r] = f.get(r, 0) + 1
    fcache[m] = f; return f
def GP(m):
    f = factor(m); P = max(f); return m // P, P
def v(f, p): return f.get(p, 0)
def cls(x, m):
    g = math.gcd(x * x, m); M = g * m; X = x ** 3; best = None
    for Q in range(1, 31):
        r = Q * X % M; t = r - M if 2 * r > M else r
        A = (Q * X - t) // M
        if math.gcd(Q, A) != 1: continue
        key = (Q * abs(t), Q)
        if best is None or key < best[0]: best = (key, Q, abs(t))
    return (g, best[1], best[2])
def allowed(c, m):
    f = factor(m); e, fe = v(f, 2), v(f, 3); G, P = GP(m)
    isGP = lambda k: G == k and P > k
    rest6 = m // (2 ** e * 3 ** fe)
    W = m // 3 ** fe
    pow2 = lambda k: m % k == 0 and (m // k) & (m // k - 1) == 0
    if c == (3, 1, 9): return isGP(3) or pow2(3) or isGP(6)
    if c == (4, 1, 8): return isGP(4) or isGP(8) or pow2(1)
    if c == (4, 1, 16): return isGP(4)
    if c == (4, 2, 16): return isGP(4) or isGP(8) or (e >= 4 and m // 2 ** e <= 21510)
    if c == (7, 1, 49): return pow2(7)
    if c in ((9, 1, 27), (9, 3, 27)): return pow2(9) or (fe >= 3 and W <= 2688) or (m % 4 == 2 and m // (2 * 3 ** fe) <= {(9, 1, 27): 8053, (9, 3, 27): 24040}[c])
    if c == (9, 1, 54): return (W % 4 == 0 and W <= 10560) or (W % 2 == 1 and fe >= 3 and W <= 15973) or (m % 4 == 2 and m // (2 * 3 ** fe) <= 15973)
    if c == (9, 2, 27): return isGP(9) or (fe >= 2 and (e, fe) != (0, 2) and rest6 <= 16046) or (m % 4 == 2 and m // (2 * 3 ** fe) <= 16046)
    if c == (9, 2, 54): return isGP(9) or (W % 4 == 0 and W <= 10560) or (W % 2 == 1 and fe >= 3 and W <= 31886) or (m % 4 == 2 and m // (2 * 3 ** fe) <= 31886)
    if c == (2, 1, 8): return isGP(2)
    if c == (2, 4, 4): return isGP(2) or isGP(6) or isGP(10)
    if c == (5, 1, 25): return isGP(5) or isGP(10) or pow2(5)
    return False
def shapestr(m):
    f = factor(m); G, P = GP(m)
    if G <= 30 and P > 30: return '%dP' % G if G > 1 else 'P'
    return '*'.join('%d^%d' % (p, k) if k > 1 else str(p) for p, k in sorted(f.items()))
blocks = [tuple(map(int, l.split())) for l in open(os.path.join(d, 'blocks.txt'))]
pairG = collections.Counter(); pairExc = []; Ecls = collections.Counter(); Eshape = collections.Counter(); Eout = []
basesG = collections.defaultdict(set); lines_no_p2 = []; p2_no_lines = 0; Ebases = set()
for i, lo, hi, n, s in blocks:
    has = set()
    for ln in gzip.open(os.path.join(d, 'done', 'blk_%05d.out.gz' % i), 'rt'):
        t = ln.split()
        if t[0] == 'P':
            b = int(t[1]); m = b - 1; G, P = GP(m); has.add(b)
            ok = G in (3, 4, 6, 8, 9) and P > G
            pairG[(G if ok else 'other')] += 1; basesG[G if ok else 'other'].add(b)
            if not ok: pairExc.append(ln.strip() + '  m=' + shapestr(m))
        elif t[0] == 'E':
            b = int(t[1]); m = b - 1; x = int(t[2]); has.add(b); Ebases.add(b)
            c = cls(x, m); a = allowed(c, m)
            Ecls[(c, a)] += 1; Eshape[(c, shapestr(m) if not shapestr(m).endswith('P') or shapestr(m) == 'P' else shapestr(m))] += 0
            Eshape[(c, (shapestr(m) if shapestr(m)[-1] == 'P' else 'smooth/other'))] += 1
            if not a: Eout.append('%s  class (g;Q;|tau|)=%s  m=%s' % (ln.strip(), c, shapestr(m)))
        elif t[0] == 'S':
            b = int(t[1]); cut2 = t[5]
            if cut2 == 'cut2=0,0' and b in has: lines_no_p2.append(b)
            if cut2 != 'cut2=0,0' and b not in has: p2_no_lines += 1
with open(pre + '_pairs.txt', 'w') as f:
    f.write('end-passing pairs %d by G = m / (largest prime factor P) (P > G):\n' % sum(pairG.values()))
    for k, c in sorted(pairG.items(), key=lambda z: str(z[0])): f.write('  G=%s  pairs %d  bases %d\n' % (k, c, len(basesG[k])))
    f.write('exceptions (G not in {3,4,6,8,9} or m not G*prime): %d\n' % len(pairExc))
    for x in pairExc: f.write('  ' + x + '\n')
with open(pre + '_ends.txt', 'w') as f:
    f.write('E lines %d at %d bases; by class (g;Q;|tau|) and whether (class, m) is in Theorem L table (with L+ additions):\n' % (sum(Ecls.values()), len(Ebases)))
    for (c, a), k in sorted(Ecls.items(), key=lambda z: -z[1]): f.write('  %-14s %-8s %d\n' % (c, 'in' if a else 'OUTSIDE', k))
    f.write('by class and shape of m:\n')
    for (c, sh), k in sorted(Eshape.items(), key=lambda z: -z[1]):
        if k: f.write('  %-14s %-14s %d\n' % (c, sh, k))
    f.write('E lines outside the table: %d\n' % len(Eout))
    for x in Eout[:5000]: f.write('  ' + x + '\n')
    f.write('bases with E/P lines but cut2=0,0: %d %s\n' % (len(lines_no_p2), lines_no_p2[:20]))
    f.write('pass-2 bases without any E/P line: %d\n' % p2_no_lines)
