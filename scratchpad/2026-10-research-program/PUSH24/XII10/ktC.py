#!/usr/bin/env python3
"""XII-10 KT-C: validation of probe.c (SKETCH section 2).

  python3 -I ktC.py prep            (on ivory) the 200 + 20 primes, and the S lines of XII-9's run for the 200
  python3 -I ktC.py run             (on eventeo) runs ./probe, checks everything, writes ktC.summary

Part 1: 200 primes 10^6 <= M <= 1,777,777 (first prime after 200 equally spaced points): the digits of R(m) of
XII-9 (list at M0 = 10^6); the prober must decide every digit-end (XII-9's run discarded every digit), with the
same digit count and list checksum as XII-9's S line; every witness is re-checked from the definitions.
Part 2: 20 primes with m > 1.6*10^7 (16 from M = 1,777,781 upward in steps of about 40,000, and M near 2.5, 3, 4,
5 million): the even classes listed at M0 = 1,777,778; every witness re-checked; exact ends J, K of every digit by
the big-integer recurrences of [C12] (capped at E): each must be < E and <= the bound implied by the witness."""
import sys, os, subprocess, time
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import lib10 as L, lib9 as L9
import mkdig, probe_check

def nextp(n):
    n += 1
    while not L9.isprime(n): n += 1
    return n

def lists():
    p1 = sorted({nextp(10 ** 6 + i * (1777000 - 10 ** 6) // 199) for i in range(200)})
    p2 = sorted({nextp(1777780 + i * 40000) for i in range(16)} | {nextp(2500000), nextp(3000000), nextp(4000000), nextp(5000000)})
    return p1, p2

def prep():
    p1, p2 = lists()
    want = {9 * M + 1 for M in p1}
    rd = os.path.join(HERE, '..', 'XII9', 'rd')
    out = []
    for fn in sorted(os.listdir(rd)):
        if not fn.endswith('.out'): continue
        for line in open(os.path.join(rd, fn)):
            if line.startswith('S ') and int(line.split()[1]) in want: out.append(line)
    open(os.path.join(HERE, 'ktC_rd_ref.txt'), 'w').writelines(out)
    print('reference S lines: %d of %d' % (len(out), len(want)))

def run():
    p1, p2 = lists()
    S = []
    t0 = time.time()
    # ---- part 1
    c9, c1 = mkdig.classes('r9old')
    with open(os.path.join(HERE, 'ktC1.in'), 'w') as f:
        for M in p1:
            ds = mkdig.digits(M, c9, c1)
            f.write('%d %d %s\n' % (9 * M + 1, len(ds), ' '.join(map(str, ds))))
    subprocess.run('./probe run w < ktC1.in > ktC1.out', shell=True, cwd=HERE, check=True)
    ref = {}
    for line in open(os.path.join(HERE, 'ktC_rd_ref.txt')):
        f = line.split(); kv = dict(v.split('=') for v in f[2:]); ref[int(f[1])] = kv
    nb = 0; mism = 0; und = 0; nd = 0; probes = 0
    for line in open(os.path.join(HERE, 'ktC1.out')):
        f = line.split()
        if f[0] == 'U': und += 1
        if f[0] != 'S': continue
        nb += 1; kv = dict(v.split('=') for v in f[2:]); r = ref.get(int(f[1]))
        nd += int(kv['n']); probes += int(kv['probes'])
        if r is None or r['C'] != kv['C'] or r['n'] != kv['n'] or r['chk'] != kv['chk'] or r['und'] != '0' or r['long'] != '0' or kv['und'] != '0': mism += 1
    bad1 = probe_check.check_wit(os.path.join(HERE, 'ktC1.out'))
    ok1 = nb == len(p1) == len(ref) and mism == 0 and und == 0 and bad1 == 0
    S.append('part 1: %d primes below 1,777,778, %d digits of R(m): undecided digit-ends %d; S lines differing from XII-9\'s run (cut, count, checksum, decisions) %d; wrong witnesses %d; cube digits computed %d (%.1f per digit-end): %s' % (
        nb, nd, und, mism, bad1, probes, probes / (2.0 * nd), 'ok' if ok1 else 'FAIL'))
    # ---- part 2
    c9, c1 = mkdig.classes('res')
    digs = {}
    with open(os.path.join(HERE, 'ktC2.in'), 'w') as f:
        for M in p2:
            ds = mkdig.digits(M, c9, c1); digs[M] = ds
            f.write('%d %d %s\n' % (9 * M + 1, len(ds), ' '.join(map(str, ds))))
    subprocess.run('./probe run w < ktC2.in > ktC2.out', shell=True, cwd=HERE, check=True)
    bad2 = probe_check.check_wit(os.path.join(HERE, 'ktC2.out'))
    wit = {}; und2 = 0
    for line in open(os.path.join(HERE, 'ktC2.out')):
        f = line.split()
        if f[0] == 'U': und2 += 1
        if f[0] == 'W': wit[(int(f[1]), int(f[2]), f[3])] = (int(f[4]), int(f[5]))
    nd2 = 0; badend = 0; maxfrac = 0.0; nlong = 0
    for M in p2:
        b = 9 * M + 1; m = 9 * M; E = L.Eend(m)
        for x in digs[M]:
            nd2 += 1
            J = L9.J_exact(b, x, cap=E); K = L9.K_exact(b, x, cap=E)
            maxfrac = max(maxfrac, J / m, K / m)
            if J >= E or K >= E: nlong += 1
            wl = wit.get((b, x, 'L')); wh = wit.get((b, x, 'H'))
            if wl is None or wh is None: badend += 1; continue
            if J > max(-wl[0] - 1, wl[1]): badend += 1
            if K > max(wh[1] + 2, wh[0] + 4): badend += 1
    ok2 = bad2 == 0 and und2 == 0 and badend == 0 and nlong == 0
    S.append('part 2: %d primes with m > 1.6*10^7 (M from %d to %d), %d digits of the even classes: undecided %d; wrong witnesses %d; exact big-integer ends: %d digits with an end >= E, largest end %.5f m, ends inconsistent with the witnesses %d: %s' % (
        len(p2), p2[0], p2[-1], nd2, und2, bad2, nlong, maxfrac, badend, 'ok' if ok2 else 'FAIL'))
    S.append('KTC-OK' if ok1 and ok2 else 'KTC-FAIL')
    S.append('(%.0f s)' % (time.time() - t0))
    open(os.path.join(HERE, 'ktC.summary'), 'w').write('\n'.join(S) + '\n')
    print('\n'.join(S))

if __name__ == '__main__':
    if sys.argv[1] == 'prep': prep()
    else: run()
