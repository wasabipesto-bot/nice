#!/usr/bin/env python3
# Referee B, PR 70 section 6: PR 68's numerical rows re-evaluated at m = 10^16 (own code; series as in ledger.py).
import math, sys
NT = 200000
PI = math.pi
M = 10**16
def sums(a, b):
    s0 = []; s1 = []
    for n in range(1, NT + 1):
        v = abs(math.sin(PI * a * n) * math.sin(PI * b * n)) / (PI * PI * b * n * n)
        s0.append(v); s1.append(math.sqrt(n) * v)
    return 2 * math.fsum(s0) + 2 / (PI * PI * b * NT), 2 * math.fsum(s1) + 4 / (PI * PI * b * math.sqrt(NT))
def norms(w, h, p, c):
    u, H = sums(w, h); v, K = sums(p, c)
    return (w + u) * (1 - p + v), H * (1 - p + v) + (w + u) * K
out = []
def pr(*a):
    s = ' '.join(str(x) for x in a); print(s); out.append(s); sys.stdout.flush()
for m in (M, 2 * 10**17):
    s7 = (7 / m) ** 0.25
    def Err(q, T, B0, B1): return math.sqrt(q) * s7 * B1 + math.sqrt(m) * B0 / T
    Tsmall = 0.00001 * m - 1
    rows = []
    # extraction
    w, h, p, c = .45, .14, .25, .065
    a0 = .026; e1 = 1 / (400 * .0424)
    lam = a0 * (1 - PI**2 * e1**2 / 6) - (1 + PI**2 * e1**2 / 4) / (3 * a0 * 6400)
    E = math.ceil(.085 * m)
    arc = (E - 5) * 7 / m
    B0, B1 = norms(w, h, p, c)
    d0 = 7 * a0
    rows.append(('extraction', w + h <= arc, p - c >= d0 + 14 / M, (w - p) * lam, Err(1, .0424 * m, B0, B1)))
    # long
    w, h, p, c = .78, .024, .736, .024
    E = math.ceil(.115 * m); arc = (E - 5) * 7 / m
    d0 = 7 * (max(0, 1 - (.115 - .0002 - 9 / M) * 7) / 2 + 7 / (2 * M) + .00007)
    B0, B1 = norms(w, h, p, c)
    rows.append(('long', w + h <= arc, p - c >= d0 + 14 / M, w - p, Err(1, Tsmall, B0, B1)))
    E = math.ceil(.085 * m); arc = (E - 5) * 7 / m
    # short Q=3, U0=7
    w, h, p, c = .56, .03, .52, .026
    d0 = 7 * (max(0, 1 - (.085 - .002 - 9 / M) * 7) / 6 + 7 / (2 * M) + .00007)
    B0, B1 = norms(w, h, p, c)
    rows.append(('short Q=3', w + h <= arc, p - c >= d0 + 14 / M, w - p, Err(3, Tsmall, B0, B1)))
    w, h, p, c = .50, .09, .43, .05
    B0s, B1s = norms(w, h, p, c)
    d0 = 7 * (max(0, 1 - (.085 - .002 - 9 / M) * 7) / 8 + 7 / (2 * M) + .00007)
    rows.append(('short Q 4..80 U0=7', w + h <= arc, p - c >= d0 + 14 / M, w - p, Err(80, Tsmall, B0s, B1s)))
    d0 = 7 * (max(0, 1 - (.085 - .002 - 9 / M) * 14) / 2 + 400 / (2 * M) + .00001 * 400)
    rows.append(('short U0 14..400', w + h <= arc, p - c >= d0 + 14 / M, w - p, Err(80, Tsmall, B0s, B1s)))
    d0 = 245 * (.00001 + 1 / M)
    rows.append(('interior', w + h <= arc, p - c >= d0 + 14 / M, w - p, Err(1, Tsmall, B0s, B1s)))
    # cross: square gcd 1 (arc of the square with g = 1), step q = 8
    w, h, p, c = .06, .024, .03, .02
    arc1 = (E - 5) * 1 / m
    d0 = 392 * (.00001 + 1 / M)
    B0, B1 = norms(w, h, p, c)
    rows.append(('cross g=1/4', w + h <= arc1, p - c >= d0 + 8 / M, w - p, Err(8, Tsmall, B0, B1)))
    for r in rows:
        pr('m=%.0e %-20s support ok %s plateau ok %s left %.6f cost %.6f ratio %.2f %s' % (m, r[0], r[1], r[2], r[3], r[4], r[3] / r[4], r[3] > r[4]))
open(sys.argv[1] if len(sys.argv) > 1 else 'ledger68.out', 'w').write('\n'.join(out) + '\n')
