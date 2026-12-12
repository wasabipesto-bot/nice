"""Analyse KT3 outputs: per pair type, count by base range, v2(m), M shape; for G4' digits: tau, P mod 4, x - m/2;
digit-sum survivors vs Lemma 5 (v2(m) odd >= 3 needed when both digits even)."""
import sys, os, glob, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from xlib import factor
from collections import Counter, defaultdict
seen = set(); byty = Counter(); g4c = Counter(); ds_bad = 0; ds_tot = Counter(); maxb = defaultdict(int); shapes = Counter()
for fn in sorted(glob.glob(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'kt3*.out'))):
    for l in open(fn):
        if not l.startswith('PAIR'): continue
        w = l.split(); b, ty, a, c = int(w[1]), w[2], int(w[3]), int(w[4])
        if (b, a, c) in seen: continue
        seen.add((b, a, c)); m = b - 1; byty[ty] += 1; maxb[ty] = max(maxb[ty], b)
        dsok = int(l.split('digitsum-ok')[1].split()[0]); ds_tot[ty] += dsok
        v2 = 0; t = m
        while t % 2 == 0: t //= 2; v2 += 1
        if 'G4p' in ty:
            if dsok and not (v2 % 2 == 1 and v2 >= 3) and a % 2 == 0 and c % 2 == 0: ds_bad += 1
            for x, tag in ((a, ty.split('-')[0]), (c, ty.split('-')[1])):
                if tag == 'G4p':
                    y = pow(x, 3, m); tau = y if y <= m // 2 else y - m; P = (x ** 3 - tau) // m
                    off = x - m // 2
                    g4c[(tau, P % 4, ('m/2%+d' % off) if abs(off) <= 4 else 'other', 'v2=%d' % v2)] += 1
        if ty == 'G3-G3':
            M = m // 3; f = factor(M); shapes['G3 M=' + ('P' if f == {M: 1} else ('2P' if M % 2 == 0 and factor(M // 2) == {M // 2: 1} else str(f)))] += 1
print("distinct end-passing pairs by type:", dict(byty)); print("largest base per type:", dict(maxb))
print("digit-sum survivors (words) by type:", dict(ds_tot)); print("G4'/F digit-sum survivors violating Lemma 5:", ds_bad)
print("G3-G3 M shapes:", dict(shapes))
print("G4' digits in end-passing pairs (tau, P mod 4, offset from m/2, v2(m)): top 30")
for k, v in g4c.most_common(30): print("  ", k, v)
