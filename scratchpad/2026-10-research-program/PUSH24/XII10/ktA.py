#!/usr/bin/env python3
"""XII-10 kill test KT-A (SKETCH section 2): the five classes with 3 | x.

  python3 -I ktA.py PART NPARTS [list]      PART in 0..NPARTS-1 selects every NPARTS-th prime of the list
  list: 'std' (default) = 220 primes of SKETCH;  or explicit primes M1,M2,...  (then no exact ends above 2e6:
  ends are replaced by 'collision exhibited')

One line per digit and end:
  D M q0 t x end | Eexact(or >=E) end/m | forms nbad | rule val T1 T3 T2 delta C main err ratio nsol bad nfalse S2ratio epsS |C-main|/err   (rule = max, unif)
"""
import sys, os, random, time
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib10 as L, lib9 as L9
from math import sqrt

CLASSES = ((2, 3), (4, 1), (4, 3), (6, 3), (8, 1))
ALPHA = 0.0885

def std_list():
    pts = [100000 + i * (1777000 - 100000) // 199 for i in range(200)] + [20000 + i * 80000 // 20 for i in range(20)]
    out = []
    for p in pts:
        M = p + 1
        while not L9.isprime(M): M += 1
        out.append(M)
    return sorted(set(out))

def ell_of(q0, t):
    """the uniform Delta-length of Lemma 4: ell = (1 - g/2)/2, g = 9/q0 - D, D = 3|t| * 0.7965/q0 (approximately;
    the proof uses the exact number of positions)."""
    D = 3 * abs(t) * 9 * ALPHA / q0
    g = 9 / q0 - D
    return (1 - g / 2) / 2

def exact_end(dg, end):
    b = dg.b; x = dg.x; E = dg.E
    if end == 'low':
        v = L9.J_exact(b, x, cap=E)
    else:
        v = L9.K_exact(b, x, cap=E)
    return v

def main():
    part, nparts = int(sys.argv[1]), int(sys.argv[2])
    arg = sys.argv[3] if len(sys.argv) > 3 else 'std'
    if arg == 'std': Ms = std_list(); big = False
    else: Ms = [int(s) for s in arg.split(',')]; big = True
    rng = random.Random(20261214)
    for idx, M in enumerate(Ms):
        if idx % nparts != part: continue
        b = 9 * M + 1; m = 9 * M
        t00 = time.time(); nd = 0
        for q0, tt in CLASSES:
            for sg in (1, -1):
                for x in L9.class9_digits(M, q0, sg * tt):
                    dg = L.Dig9(M, x); nd += 1
                    prof = L.nu_profile(M, dg.sp, 60)
                    for end in ('low', 'high'):
                        # 1. exact end
                        if not big:
                            e = exact_end(dg, end)
                            es = '%d %.5f' % (e, e / m) if e < dg.E else '>=E %.5f' % (e / m)
                        else:
                            es = 'na na'
                        # 2. digit forms
                        nbad = 0
                        klo, khi = dg.cube_range(end)
                        for _ in range(400):
                            k = rng.randrange(klo, khi + 1)
                            if dg.cube_form(k)[3] != L.cube_digit(b, x, k): nbad += 1
                            p = rng.randrange(2, dg.E - 3)
                            ref = L.sq_low(b, x, p) if end == 'low' else L.sq_high(b, x, p)
                            if dg.sq_form(end, p)[1] != ref: nbad += 1
                        # definitional digits at the first 30 positions
                        if end == 'low':
                            sq, cu = L9.low_digits(b, x, 30)
                            for j in range(30):
                                if L.cube_digit(b, x, -j - 1) != cu[j]: nbad += 1
                                if j >= 2 and L.sq_low(b, x, j) != sq[j]: nbad += 1
                        else:
                            sq, cu = L9.high_digits(b, x, 30)
                            for j in range(30):
                                if L.cube_digit(b, x, j) != cu[j]: nbad += 1
                                if j >= 1 and L.sq_high(b, x, j) != sq[j - 1]: nbad += 1
                        out = 'D %d %d %d %d %s | %s | forms %d' % (M, q0, sg * tt, x, end, es, nbad)
                        # 3. rectangles
                        # above 2.5e7 only the rectangle of the proof of Lemma 4 (exact sizes T1, T3), for cost
                        for rule in (('max', 'unif') if M <= 25000000 else ('proof',)):
                            if rule == 'proof':
                                R, case = L.proof_rectangle(dg, q0, end, L.geomA(q0, tt, M)[0])
                                if R is not None: R.val = (R.be - R.al) * (1 - R.W)
                            else:
                                R = L.rectangle(dg, q0, end, rule=rule, ell=ell_of(q0, tt) - 2e-6)
                            if R is None:
                                out += ' | %s NONE' % rule; continue
                            C, nsol, bad, nfalse, first = L.lemmaR_count(dg, R, verify=True)
                            if not L.matched_ok(dg, R, samples=200, rng=rng): bad += 1000000
                            S2 = L.S2_exact(dg, R)
                            mainv = R.T1 ** 2 * S2 / M
                            err0 = sqrt(M) * R.T1 * R.T2 * R.T3
                            err = err0 + 4 * R.T1 * R.T2 * R.T3
                            eps = L.epsS_bound(M, R.T2, R.T3, prof, 60)
                            out += ' | %s %.4f %d %d %d %d %.6e %.6e %.6e %.4f %d %d %d %.4f %.4f %.4f' % (
                                rule, R.val, R.T1, R.T3, R.T2, R.delta, C, mainv, err, mainv / err, nsol, bad, nfalse,
                                S2 / (R.T2 ** 2 * R.T3 ** 2 / M), eps, abs(C - mainv) / err)
                        print(out); sys.stdout.flush()
        print('B %d digits %d  %.1fs' % (M, nd, time.time() - t00)); sys.stdout.flush()
    print('KTA-END')

main()
