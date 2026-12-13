"""Experiment (data, not a proof): where do the candidate words of DAN12/C12 die?
For every CAND word (b, a, c, u, v) with b >= 3000 (it passes both ends and the digit sum) compute the exact digits of
n^2 and n^3, cut them into the 5 square and 10 cube segments, and for every cube segment report
  X_j = sum of Y_i over the exponents above the segment (the "x^3" of that segment: its digits are the quadratic with
        leading coefficient X_j/2m; X = c^3 at the low end, a^3 at the high end),
  slow_j = min over 1 <= q <= 2g of |q X_j mod g m|  (g = gcd(a^2, c^2, m)),
  the number of digit values it shares with each square segment, and the random rate len2*len3/m.
Usage: python3 -I mid.py > mid.out
"""
import sys
sys.dont_write_bytecode = True
from math import gcd

P = '/home/claude/projects/nice/scratchpad/2026-10-research-program/'


def digits(N, b):
    d = []
    while N:
        N, r = divmod(N, b); d.append(r)
    return d


def cen(v, mod):
    v %= mod
    return v - mod if 2 * v > mod else v


cands = []
for line in open(P + 'DAN12/C12/all_cands.txt'):
    w = line.split()
    if w[0] == 'CAND' and int(w[1]) >= 3000:
        cands.append(tuple(int(t) for t in w[1:6]))
print('candidate words with b >= 3000:', len(cands))
print('columns: b a c u v g | per long cube segment (length >= m/25): start, length, slow_j (FAST if > m/50) | '
      'min and max of (shared digit values)/(len2*len3/m) over the long square segments')
nfast = 0; minratio = 9e9; maxratio = 0.0; nwords_fast = 0; allslow = []
for (b, a, c, u, v) in cands:
    m = b - 1; L = u + v
    n = (a * (b ** L - b ** v) + c * (b ** v - 1)) // m
    d2 = digits(n * n, b); d3 = digits(n ** 3, b)
    assert len(set(d2) | set(d3)) < b          # a candidate, not a nice number
    e2 = sorted(set([0, v, 2 * v, L, L + v, 2 * L])); e3 = sorted(set([0, v, 2 * v, 3 * v, L, L + v, L + 2 * v, 2 * L, 2 * L + v, 3 * L]))
    segs2 = [(e2[i], min(e2[i + 1], len(d2))) for i in range(len(e2) - 1)]
    segs3 = [(e3[i], min(e3[i + 1], len(d3))) for i in range(len(e3) - 1)]
    g = gcd(gcd(a * a, m), gcd(c * c, m))
    Y = {}
    for e, y in ((0, -c ** 3), (v, 3 * c * c * (c - a)), (2 * v, -3 * c * (c - a) ** 2), (3 * v, (c - a) ** 3), (L, 3 * c * c * a),
                 (L + v, -6 * a * c * (c - a)), (L + 2 * v, 3 * a * (c - a) ** 2), (2 * L, -3 * a * a * c), (2 * L + v, 3 * a * a * (c - a)),
                 (3 * L, a ** 3)):
        Y[e] = Y.get(e, 0) + y
    long2 = [(lo, hi) for lo, hi in segs2 if hi - lo >= m / 25]
    out = []; hasfast = False
    for (lo, hi) in segs3:
        if hi - lo < m / 25:
            continue
        X = -sum(y for e, y in Y.items() if e <= lo)
        slow = min(abs(cen(q * X, g * m)) for q in range(1, 2 * g + 1))
        S3 = set(d3[lo:hi])
        ratios = [len(S3 & set(d2[l2:h2])) / ((hi - lo) * (h2 - l2) / m) for l2, h2 in long2]
        fast = slow > m / 50
        if fast:
            hasfast = True; nfast += 1
            minratio = min(minratio, min(ratios)); maxratio = max(maxratio, max(ratios))
        out.append('[%d, %d, %s | %.2f..%.2f]' % (lo, hi - lo, 'FAST' if fast else str(slow), min(ratios), max(ratios)))
    nwords_fast += hasfast
    if not hasfast:
        allslow.append((b, a, c, u, v))
    print(b, a, c, u, v, g, '|', ' '.join(out))
print('words with at least one FAST long cube segment: %d of %d' % (nwords_fast, len(cands)))
print('FAST long cube segments: %d; shared values / random rate against every long square segment: min %.3f, max %.3f'
      % (nfast, minratio, maxratio))
print('words whose long cube segments are all slow:', allslow)
