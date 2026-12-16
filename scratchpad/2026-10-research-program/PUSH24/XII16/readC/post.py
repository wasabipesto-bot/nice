# Reading C: merge exact ends with the Theorem B' bound (own implementation, gen.py) and the table of Theorem L.
import json, sys, math
from fractions import Fraction as Fr
sys.path.insert(0, '.')
import gen
meta = json.load(open(sys.argv[2] if len(sys.argv) > 2 else 'meta.json'))
idx = {(d['m'], d['x']): d for d in meta}
rows = []
viol = []; longout = []; nobound = 0
bylab = {}
for line in open(sys.argv[1] if len(sys.argv) > 1 else 'ends.out'):
    f = line.split()
    m, x, J, K, rl, rh, z2, z3, L = map(int, f[:9]); sec = float(f[9])
    d = idx[(m, x)]
    Bs = [Fr(B) for B, D, c in d['B'] if B != 'None']
    B = min(Bs) if Bs else None
    E10 = -(-m // 10)
    nmax = d['nmax']
    rels = d['rels']
    cls = sorted({(g, Q, abs(t)) for g, Q, t, A in rels})
    fm = None
    rec = dict(label=d['label'], m=m, x=x, cls=cls, J=J, K=K, rl=rl, rh=rh, B=B, sec=sec, nmax=nmax)
    if B is None: nobound += 1
    else:
        bad = []
        if J > B: bad.append('J')
        if K > B + 6: bad.append('K')
        if rl == -1 and nmax <= B + 1: bad.append('rl-uncut')   # cannot happen: nmax >= B+20
        if rl > B: bad.append('runlow')
        if rh > B: bad.append('runhigh')
        if bad: viol.append((rec, bad))
    longend = J >= E10 or K >= E10
    rec['long'] = longend
    if longend:
        ok = any(gen.in_table(c, m, fm) or gen.lplus_g9_m2mod4(c, m) for c in cls)
        if not ok: longout.append(rec)
    rows.append(rec)
    bylab.setdefault(d['label'], []).append(rec)
print("records", len(rows), "with a B' bound", len(rows) - nobound, "violations", len(viol), "long ends outside the table", len(longout))
for r, b in viol: print("VIOL", b, r)
for r in longout: print("LONG-OUTSIDE", r)
print()
print("| shape | m | class digits run | longest J or K / m | max end / B' (J, K-6) | max cube run / B' | long ends (in table) |")
print("|---|---|---|---|---|---|---|")
for lab, rs in bylab.items():
    m = rs[0]['m']
    mx = max(max(r['J'], r['K']) for r in rs)
    rat = [max(Fr(r['J']), Fr(r['K'] - 6)) / r['B'] for r in rs if r['B']]
    rr = [Fr(max(r['rl'] if r['rl'] >= 0 else 0, r['rh'] if r['rh'] >= 0 else 0)) / r['B'] for r in rs if r['B']]
    nl = sum(r['long'] for r in rs)
    print(f"| {lab} | {m:.4g} | {len(rs)} | {mx/m:.5f} | {float(max(rat)) if rat else float('nan'):.4f} | {float(max(rr)) if rr else float('nan'):.4f} | {nl} |")
print()
print("per-digit detail: label m x classes J K runlow runhigh B'")
for r in rows:
    print(r['label'], r['m'], r['x'], r['cls'], r['J'], r['K'], r['rl'], r['rh'], (f"{float(r['B']):.1f}" if r['B'] else None), r['sec'])
