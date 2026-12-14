#!/usr/bin/env python3
"""XII-8 analysis of midseg output (data, not a proof).   python3 -I midan.py mid.0.out mid.1.out ... > midan.out

For every word (b, a, c, u, v) and every cube segment of length >= m/25:
  X      = -(sum of the coefficients Y_f of m^3 n^3 at exponents f <= lo): the 'cube' of the segment;
  z_j    = j X / (G m) mod 1,  M = the largest prime factor of m, G = m / M (called g in the code);
  Rres   = sum_{j=1}^{2g-1} 2 F(jM/b) D_T(z_j),  T = (len - 12)//2   (resonant part of the certificate, |V| <= 1);
  err    = (sqrt(m/gcd(X,m))/T) (b/n2 - 1/2), n2 = ceil(T2/2), T2 = (longer end - 12)//2   (non-resonant part);
  mneed  = m (err / (1/2 - Rres))^2: the size of m at which this segment would close the word at the same proportions
           (inf when Rres >= 1/2);
  ratio  = (number of distinct values shared with a square segment) / (len2 len3 / m).
Per word the best designated segment (smallest mneed among the middle segments of length min(u, v)) is kept.
"""
import sys, math, collections

def isprime(n):
    if n < 2: return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0: return n == p
    d, s = n - 1, 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17):
        x = pow(a, d, n)
        if x in (1, n - 1): continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1: break
        else: return False
    return True

def maxprime(n):
    p = 1; d = 2
    while d * d <= n:
        while n % d == 0: p = d; n //= d
        d += 1 if d == 2 else 2
    return n if n > 1 else p

def Fhat(t):
    t = abs(t)
    return (2 - t + math.sin(math.pi * t) / math.pi) / 4 if t <= 2 else 0.0

def DT(T, num, den):
    """Fejer kernel D_T(num/den) with exact reduction of num mod den."""
    r = num % den
    if r == 0: return 1.0
    z = r / den
    return (math.sin(math.pi * T * z) / (T * math.sin(math.pi * z))) ** 2

def cen(v, mod):
    v %= mod
    return v - mod if 2 * v > mod else v

def words(files):
    cur = None
    for fn in files:
        for ln in open(fn):
            t = ln.split()
            if not t: continue
            if t[0] == 'W':
                if cur: yield cur
                cur = {'w': tuple(map(int, t[1:6])), 'l2': int(t[6]), 'l3': int(t[7]), 'distinct': int(t[8]), 'Q': [], 'C': []}
            elif t[0] == 'Q': cur['Q'].append((int(t[2]), int(t[3])))
            elif t[0] == 'C': cur['C'].append((int(t[2]), int(t[3]), int(t[4]), list(map(int, t[5:]))))
        if cur: yield cur
        cur = None

def main():
    stats = collections.defaultdict(list)       # key -> list of (mneed, Rres, minratio_longsq, ratio_design, word, segname)
    nwords = 0; zero_design = 0; minr_all = 9e9; maxr_all = 0.0; nfastseg = 0; zero_any = []
    for W in words(sys.argv[1:]):
        if not W['C'] or any(len(x[3]) != len(W['Q']) for x in W['C']) or W['C'][-1][1] != W['l3']:
            continue                                   # truncated record (a run still in progress)
        b, a, c, u, v = W['w']; m = b - 1; L = u + v; nwords += 1
        M = maxprime(m); g = m // M; pr = (g <= 9)       # g is the cofactor G = m / (largest prime factor)
        Y = {}
        for e, y in ((0, -c ** 3), (v, 3 * c * c * (c - a)), (2 * v, -3 * c * (c - a) ** 2), (3 * v, (c - a) ** 3), (L, 3 * c * c * a),
                     (L + v, -6 * a * c * (c - a)), (L + 2 * v, 3 * a * (c - a) ** 2), (2 * L, -3 * a * a * c),
                     (2 * L + v, 3 * a * a * (c - a)), (3 * L, a ** 3)):
            Y[e] = Y.get(e, 0) + y
        names = {3 * a * c * c - 2 * c ** 3: 'X1', 3 * a * a * c - 2 * a ** 3: 'X7', a ** 3 + 3 * a * c * c - 6 * a * a * c: 'X5',
                 c ** 3 - 6 * a * c * c + 3 * a * a * c: 'X3'}
        # square end used by the certificate: the longer end
        if u >= v: sq_idx = len(W['Q']) - 1; T2 = (u - 12) // 2
        else: sq_idx = 0; T2 = (v - 12) // 2
        n2 = -(-T2 // 2)
        longsq = [i for i, (lo, hi) in enumerate(W['Q']) if hi - lo >= m / 25]
        best = None
        mn = min(u, v)
        for (lo, hi, dup, cnt) in W['C']:
            ln3 = hi - lo
            if ln3 < m / 25 or lo == 0 or hi >= W['l3']: continue          # middle segments only
            X = -sum(y for e, y in Y.items() if e <= lo)
            T = (ln3 - 12) // 2
            Rres = sum(2 * Fhat(j * M / b) * DT(T, j * X, g * m) for j in range(1, 2 * g))
            err = math.sqrt(m / math.gcd(X, m)) / T * (b / n2 - 0.5)
            mneed = m * (err / (0.5 - Rres)) ** 2 if Rres < 0.5 else float('inf')
            ratios = [cnt[i] / (ln3 * (W['Q'][i][1] - W['Q'][i][0]) / m) for i in longsq]
            rdes = cnt[sq_idx] / (ln3 * (W['Q'][sq_idx][1] - W['Q'][sq_idx][0]) / m)
            name = names.get(X, 'other')
            slow = min(abs(cen(j * X, g * m)) for j in range(1, 2 * g))
            if Rres < 0.25:
                nfastseg += 1; minr_all = min(minr_all, min(ratios)); maxr_all = max(maxr_all, max(ratios))
                if min(cnt[i] for i in longsq) == 0: zero_any.append((W['w'], name))
            if ln3 >= mn and name != 'other':
                rec = (mneed, Rres, min(ratios), rdes, cnt[sq_idx], W['w'], name, slow, err)
                if best is None or rec[0] < best[0]: best = rec
        exc = (a + c == m)
        key = ('G=%d' % g, 'a+c=m' if exc else 'generic')
        if best is None: stats[key + ('NOSEG',)].append((float('inf'), 9, 0, 0, 0, W['w'], '-', 0, 0)); continue
        stats[key].append(best)
        if best[4] == 0: zero_design += 1
    print('words read:', nwords)
    print('middle cube segments with Rres < 0.25: %d; shared values / random rate against every long square segment: min %.3f max %.3f; '
          'with no shared value against some long square segment: %d %s' % (nfastseg, minr_all, maxr_all, len(zero_any), zero_any[:5]))
    print('words whose best designated cube segment shares no value with the designated square end:', zero_design)
    print()
    print('per class: words | best designated segment per word: Rres quantiles (50, 90, 99, max) | words with Rres >= 0.5 | '
          'mneed quantiles (50, 90, 99, max finite) | shared/random with the designated square end: min, median')
    for key in sorted(stats):
        R = stats[key]; n = len(R)
        rr = sorted(x[1] for x in R); mm = sorted(x[0] for x in R if x[0] < float('inf')); ninf = n - len(mm)
        q = lambda s, p: s[min(len(s) - 1, int(p * len(s)))] if s else float('nan')
        rat = sorted(x[3] for x in R)
        print('%-28s %6d | %.4f %.4f %.4f %.4f | %5d | %.3g %.3g %.3g %.3g | %.3f %.3f' % (
            str(key), n, q(rr, .5), q(rr, .9), q(rr, .99), rr[-1], ninf, q(mm, .5), q(mm, .9), q(mm, .99), mm[-1] if mm else float('nan'),
            rat[0], q(rat, .5)))
        worst = sorted(R, key=lambda x: -x[0])[:3]
        for x in worst:
            print('      worst: word %s seg %s Rres %.4f err %.4f mneed %.3g slow %d shared/random %.3f (count %d)' % (x[5], x[6], x[1], x[8], x[0], x[7], x[3], x[4]))
        names = collections.Counter(x[6] for x in R)
        print('      best segment used:', dict(names))

main()
