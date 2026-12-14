"""compare restab 'all' per-prime lines with ck tab lines; recompute the threshold column independently"""
import sys
for G in (3, 8, 9, 4):
    rt = {}; T = None
    for ln in open('rt_%d.txt' % G):
        f = ln.split()
        if f[0] == 'P': rt[int(f[1])] = (int(f[2]), int(f[3]), float(f[4]), float(f[5]))
        elif f[0] == 'T': T = ln.strip()
    ck = {}; mind = None
    for ln in open('ck_%d.txt' % G):
        f = ln.split(); M = int(f[1]); ck[M] = (int(f[2]), int(f[3]), float(f[4]), float(f[5]))
        d = int(f[6])
        if int(f[3]) > 0: mind = d if mind is None else min(mind, d)
    assert set(rt) == set(ck), (G, len(rt), len(ck))
    dn = sum(1 for M in rt if rt[M][:2] != ck[M][:2])
    dB = max(abs(rt[M][2] - ck[M][2]) for M in rt); dP = max(abs(rt[M][3] - ck[M][3]) for M in rt)
    last = max([M for M in ck if ck[M][3] >= 0.5] or [0])
    margin_after = max(ck[M][3] for M in ck if M > last)
    print('G=%d primes %d pairs %d digit/pair-count mismatches %d max|dB| %.2e max|dPhi| %.2e maxB %.6f last Phi>=1/2: %d; max Phi above it %.6f; least best-seg dist %s' % (
        G, len(ck), sum(v[1] for v in ck.values()), dn, dB, dP, max(v[2] for v in ck.values()), last, margin_after, mind))
    print('   author:', T)
