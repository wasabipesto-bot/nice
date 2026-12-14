"""summarize.py -- coverage table from `cover run` compact output (COVER_COMPACT=1).
Line: b cls status unc tot steps tc_us tt_us uncert-classes [long digits]
cls: 0 prime, 1 GP, 2 2a3b, 3 R>2/3, 4 R13-23, 5 R<1/3.  status: C cert, T treated+closed, L long end, W weak (unc > m/4).
Usage: python3 -I summarize.py FILE [REMAINING_OUT]"""
import sys, gzip
from collections import Counter, defaultdict

CLS = ['prime', 'GP', '2a3b', 'R>2/3', 'R13-23', 'R<1/3']
cnt = defaultdict(Counter)
tc = defaultdict(list); tt = defaultdict(list); steps = defaultdict(list)
pat = defaultdict(Counter)
dec = defaultdict(Counter)           # by million: rest classes, status
uncfrac = defaultdict(list)
longs = []
rem = []
n = 0
for ln in open(sys.argv[1]):
    f = ln.split()
    if len(f) < 9 or not f[0].isdigit(): continue
    b, c, st = int(f[0]), int(f[1]), f[2]
    unc, tot, stp, tcu, ttu = int(f[3]), int(f[4]), int(f[5]), float(f[6]), float(f[7])
    n += 1
    cnt[c][st] += 1
    tc[c].append(tcu); tt[c].append(ttu); steps[c].append(stp)
    if c >= 3:
        dec[b // 1000000][st] += 1
        uncfrac[c].append(unc / tot if tot else 0)
    if st in 'WL':
        pat[c][f[8]] += 1
        if c >= 3: rem.append((b, st, f[8]))
    if st == 'L': longs.append(ln.strip())

def q(v, p):
    v = sorted(v); return v[min(len(v) - 1, int(p * len(v)))] if v else 0

print(f'bases {n}')
print('| class | bases | cover alone (C) | after exact treatment (T) | closed total | remaining: cover too weak (W) | remaining: long end (L) | median uncertified share | cover µs median / p99 / max | steps median / max | treatment µs mean (T,L bases) |')
print('|---|---|---|---|---|---|---|---|---|---|---|')
tot_rest = Counter()
for c in range(6):
    C = cnt[c]; nb = sum(C.values())
    if not nb: continue
    if c >= 3: tot_rest.update(C)
    tts = [t for t, s in zip(tt[c], [None] * len(tt[c])) if t > 0]
    mu = q(uncfrac[c], 0.5) if c >= 3 else float('nan')
    print(f"| {CLS[c]} | {nb} | {C['C']} | {C['T']} | {C['C'] + C['T']} ({100 * (C['C'] + C['T']) / nb:.1f} %) | {C['W']} | {C['L']} | "
          f"{mu:.3f} | {q(tc[c], .5):.0f} / {q(tc[c], .99):.0f} / {max(tc[c]):.0f} | {q(steps[c], .5)} / {max(steps[c])} | "
          f"{(sum(tts) / len(tts)) if tts else 0:.0f} |")
nr = sum(tot_rest.values())
print(f"\n**rest (R>2/3 + R13-23 + R<1/3): {nr} bases; closed {tot_rest['C'] + tot_rest['T']} = {100 * (tot_rest['C'] + tot_rest['T']) / nr:.2f} %"
      f" (cover alone {tot_rest['C']}, after treatment {tot_rest['T']}); remaining {tot_rest['W'] + tot_rest['L']}**\n")
print('closed share of the rest by million (b // 10^6):')
for k in sorted(dec):
    D = dec[k]; s = sum(D.values())
    print(f"  {k}: {s} bases, cover {100 * D['C'] / s:.1f} %, +treat {100 * D['T'] / s:.2f} %, W {100 * D['W'] / s:.1f} %, L {D['L']}")
print('\nmost frequent uncertified-class patterns among remaining bases (g/d of the classes left):')
for c in range(3, 6):
    print(f'  {CLS[c]}: ' + '; '.join(f'{p} ×{k}' for p, k in pat[c].most_common(8)))
print(f'\nL lines (a treated digit with an end >= h): {len(longs)}')
for l in longs[:50]: print('  ' + l)
if len(sys.argv) > 2:
    with gzip.open(sys.argv[2], 'wt') as g:
        g.write('# remaining bases outside prime/GP/2a3b: delta-encoded b, status (W cover too weak, L long end), uncertified classes g/d\n')
        prev = 0
        for b, st, p in rem:
            g.write(f'{b - prev} {st} {p}\n'); prev = b
