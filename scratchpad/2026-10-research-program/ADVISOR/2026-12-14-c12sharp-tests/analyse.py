"""Summaries of endsdet output (c12sharp).  usage: python3 -I analyse.py FILE g"""
import sys, math, collections
fn, g = sys.argv[1], int(sys.argv[2])
rows = []
for line in open(fn):
    f = line.split()
    if f[0] != 'R' or f[8] in ('lead0',):
        continue
    side, b, M, x, t, E = f[1], int(f[2]), int(f[3]), int(f[4]), int(f[5]), int(f[6])
    kind, pn, po, val, entC, entS, mask = f[8], int(f[9]), int(f[10]), int(f[11]), int(f[13]), int(f[14]), int(f[15])
    entQ, nQ = int(f[16]), int(f[17])
    rows.append(dict(side=side, b=b, m=b - 1, M=M, x=x, t=t, E=E, r=E / (b - 1), kind=kind, pn=pn, po=po, val=val,
                     entC=entC, entS=entS, mask=mask, entQ=entQ, nQ=nQ))
bases = sorted({r['b'] for r in rows})
print(f"file {fn}: {len(rows)} digit-ends, {len(bases)} bases, m from {bases[0]-1} to {bases[-1]-1}")
# largest end per base
mx = collections.defaultdict(float)
for r in rows:
    mx[r['b']] = max(mx[r['b']], r['r'])
top = sorted(rows, key=lambda r: -r['r'])[:12]
print("largest ends:")
for r in top:
    m = r['m']
    print(f"  {r['side']} m={m} M={r['M']} x={r['x']} t={r['t']} E/m={r['r']:.5f} kind={r['kind']} new={r['pn']} old={r['po']} "
          f"entQ/m={r['entQ']/m if r['entQ']>=0 else -1:.5f} (E-entQ)/sqrt(m)={(r['E']-r['entQ'])/math.sqrt(m) if r['entQ']>=0 else float('nan'):.2f} nQ={r['nQ']}")
# bins of m: max over bases
print("max end/m by range of m (and share of bases whose max >= 0.09):")
edges = [1e4, 3e4, 1e5, 3e5, 1e6, 3e6, 1e7, 2e7]
for lo, hi in zip(edges, edges[1:]):
    bb = [b for b in bases if lo <= b - 1 < hi]
    if not bb: continue
    v = [mx[b] for b in bb]
    print(f"  m in [{lo:.0e},{hi:.0e}): {len(bb)} bases, max {max(v):.5f}, median-of-max {sorted(v)[len(v)//2]:.5f}, share>=0.09 {sum(1 for z in v if z>=0.09)/len(v):.2f}")
# long ends: what ends them
for thr in (0.05, 0.09):
    L = [r for r in rows if r['r'] >= thr]
    print(f"ends >= {thr}m: {len(L)}; kinds {dict(collections.Counter(r['kind'] for r in L))}; sides {dict(collections.Counter(r['side'] for r in L))}")
L = [r for r in rows if r['r'] >= 0.05]
if L:
    big = [r for r in L if r['m'] >= 1e6]
    for lab, S in (("all long", L), ("long, m>=1e6", big)):
        if not S: continue
        d = sorted((r['E'] - r['entQ']) / math.sqrt(r['m']) for r in S if r['entQ'] >= 0)
        e = sorted(r['entQ'] / r['m'] for r in S if r['entQ'] >= 0)
        nq = sorted(r['nQ'] for r in S)
        nn = sum(1 for r in S if r['entQ'] < 0)
        if d: print(f"  {lab}: n={len(S)} (no compatible cube: {nn}); entQ/m in [{e[0]:.4f},{e[-1]:.4f}] median {e[len(e)//2]:.4f}; (E-entQ)/sqrt(m): min {d[0]:.2f} median {d[len(d)//2]:.2f} max {d[-1]:.2f}; nQ min {nq[0]} median {nq[len(nq)//2]} max {nq[-1]}")
    # partner position for square-cube kinds
    sc = [r for r in L if r['kind'] in ('SC', 'CS')]
    if sc:
        fr = sorted(abs(r['po']) / max(1, r['E']) for r in sc)
        print(f"  square-cube collisions: partner position / E: min {fr[0]:.3f} median {fr[len(fr)//2]:.3f} max {fr[-1]:.3f}")
    cc = [r for r in L if r['kind'] == 'CC']
    if cc:
        gap = sorted(abs(abs(r['pn']) - abs(r['po'])) for r in cc)
        print(f"  cube-cube collisions: |pos difference| min {gap[0]} median {gap[len(gap)//2]} max {gap[-1]}")
    ss = [r for r in L if r['kind'] == 'SS']
    if ss:
        gap = sorted(abs(abs(r['pn']) - abs(r['po'])) for r in ss)
        print(f"  square-square: pos difference min {gap[0]} max {gap[-1]}")
# dependence on M mod small numbers: max end per digit by residue
print("per-digit max(J,K)/m, by residue of M (mean of base maxima; share of bases with max >= 0.09):")
for q in (3, 4, 8, 9, 12, 5, 7):
    by = collections.defaultdict(list)
    for b in bases:
        if b - 1 < 1e5: continue
        M = (b - 1) // (3 if g == 3 else 8)
        by[M % q].append(mx[b])
    s = "  M mod %d: " % q + "; ".join(f"{k}: n={len(v)} mean {sum(v)/len(v):.4f} >=.09 {sum(1 for z in v if z>=0.09)}" for k, v in sorted(by.items()))
    print(s)
# side and sign
for key in ('side', 't'):
    by = collections.defaultdict(list)
    for r in rows:
        if r['m'] >= 1e5: by[r[key]].append(r['r'])
    print(f"by {key}: " + "; ".join(f"{k}: n={len(v)} max {max(v):.4f} share>=.09 {sum(1 for z in v if z>=.09)/len(v):.3f}" for k, v in sorted(by.items())))
# digits per base and how many long
cnt = collections.Counter(len({r['x'] for r in rows if r['b'] == b}) for b in bases)
print("digits per base:", dict(cnt))
