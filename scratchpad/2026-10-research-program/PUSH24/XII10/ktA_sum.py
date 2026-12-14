#!/usr/bin/env python3
"""XII-10 KT-A: summary of ktA.out.   python3 -I ktA_sum.py ktA.out [more files]  > ktA.summary"""
import sys, os
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib10 as L

MA = {(2, 3): 1552263, (4, 1): 16161395, (4, 3): 388061, (6, 3): 271314, (8, 1): 311261}

def main():
    rows = []; nbase = 0
    for fn in sys.argv[1:]:
        for line in open(fn):
            if line.startswith('B '): nbase += 1
            if not line.startswith('D '): continue
            parts = [p.strip() for p in line.split('|')]
            f = parts[0].split()
            M, q0, t, x, end = int(f[1]), int(f[2]), int(f[3]), int(f[4]), f[5]
            es = parts[1].split()
            forms = int(parts[2].split()[1])
            rules = {}
            for p in parts[3:]:
                g = p.split()
                if g[1] == 'NONE': rules[g[0]] = None; continue
                rules[g[0]] = dict(val=float(g[1]), T1=int(g[2]), T3=int(g[3]), T2=int(g[4]), delta=int(g[5]), C=float(g[6]),
                                   main=float(g[7]), err=float(g[8]), ratio=float(g[9]), nsol=int(g[10]), bad=int(g[11]),
                                   nfalse=int(g[12]), S2r=float(g[13]), dev=float(g[15]))
            rows.append((M, q0, t, x, end, es, forms, rules))
    print('KT-A summary: bases %d, digit-ends %d' % (nbase, len(rows)))
    k1 = [(r[0], r[1], r[2], r[3], r[4], r[5]) for r in rows if r[5][0] == '>=E' and r[0] >= 500000]
    k1s = [(r[0], r[1], r[2], r[3], r[4], r[5]) for r in rows if r[5][0] == '>=E' and r[0] < 500000]
    print('rule K1 (an exact end >= E at M >= 500000): %d   (below 500000: %d)' % (len(k1), len(k1s)))
    for r in (k1 + k1s)[:20]: print('   ', r)
    k2 = sum(1 for r in rows if r[6] or any(v and v['bad'] for v in r[7].values()))
    print('rule K2 (a digit form fails, or a solution in a matched rectangle is not a real collision, or the matched condition fails at a sampled point): %d' % k2)
    k3 = sum(1 for r in rows for v in r[7].values() if v and v['dev'] > 1.0)
    print('rule K3 (|C - main| > (sqrt(M) + 4) T1 T2 T3): %d;  largest |C - main|/bound: %.4f' % (k3, max(v['dev'] for r in rows for v in r[7].values() if v)))
    none = sum(1 for r in rows for k, v in r[7].items() if v is None)
    print('rectangles not found: %d' % none)
    nsol = sum(v['nsol'] for r in rows for v in r[7].values() if v); nfalse = sum(v['nfalse'] for r in rows for v in r[7].values() if v)
    print('solutions examined (each compared with the two real digits): %d, of which with z in {0, M-1} (exempt): %d' % (nsol, nfalse))
    print()
    print('per class: digit-ends; largest exact end/m (M >= 500000; all M); smallest val (rule max); smallest S2/(T2^2 T3^2/M);')
    print('  rule K4: smallest main/bound of the proof-type rectangle (rule unif) among M >= M_A, and among all M with the M where it first stays > 1')
    for (q0, t) in sorted(MA):
        rs = [r for r in rows if r[1] == q0 and abs(r[2]) == t]
        if not rs: print('  (%d; +-%d): no digit' % (q0, t)); continue
        ends = [(float(r[5][1]) if r[5][1] != 'na' else -1.0, r[0], r[3], r[4]) for r in rs]      # 'na': ends not computed (large M)
        eb = max(e for e in ends if e[1] >= 500000) if any(e[1] >= 500000 for e in ends) else (0, 0, 0, '')
        ea = max(ends)
        vmin = min(r[7]['max']['val'] for r in rs if r[7].get('max'))
        s2 = min(v['S2r'] for r in rs for v in r[7].values() if v)
        s2max = max(v['S2r'] for r in rs for v in r[7].values() if v)
        for r in rs:
            if 'proof' in r[7] and 'unif' not in r[7]: r[7]['unif'] = r[7]['proof']; r[7].setdefault('max', r[7]['proof'])
        above = [r for r in rs if r[0] >= MA[(q0, t)] and r[7].get('unif')]
        ra = min(r[7]['unif']['ratio'] for r in above) if above else None
        # largest M with a unif ratio <= 1
        fails = [r[0] for r in rs if r[7].get('unif') and r[7]['unif']['ratio'] <= 1.0]
        rmin = min((r[7]['unif']['ratio'], r[0]) for r in rs if r[7].get('unif'))
        rmaxrule = min((r[7]['max']['ratio'], r[0]) for r in rs if r[7].get('max'))
        print('  (%d; +-%d): n %d | end/m: %.5f (M=%d, x=%d, %s) for M >= 5e5; %.5f (M=%d) all | min val %.4f | S2 ratio in [%.4f, %.4f] |' % (
            q0, t, len(rs), eb[0], eb[1], eb[2], eb[3], ea[0], ea[1], vmin, s2, s2max))
        print('       K4: M_A = %d; digit-ends at M >= M_A: %d, smallest main/bound there: %s; largest M with main/bound <= 1: %s; smallest ratio overall %.4f (M=%d); rule max: %.4f (M=%d)' % (
            MA[(q0, t)], len(above), '%.4f' % ra if ra is not None else 'none in the list', max(fails) if fails else 'none', rmin[0], rmin[1], rmaxrule[0], rmaxrule[1]))
    print('KTA-SUMMARY-END')

main()
