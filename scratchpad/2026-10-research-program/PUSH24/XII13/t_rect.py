import sys, os, random, time
sys.dont_write_bytecode = True; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib13 as L
rng = random.Random(13)
num, den = 7, 100
al = num / den
t0 = time.time()
tot = {}
for M in (20011, 50021, 100003):
    m = 3 * M; E = L.Eend(m, num, den)
    for q0, ts in ((1, (2, 3, 4, 5)), (2, (1, 3, 5)), (3, (1, 2, 4))):
        for t in ts:
            for sg in (1, -1):
                for x in L.class3_digits(M, q0, sg * t):
                    dg = L.Dig3(M, x, E)
                    ell = L.geomA3(q0, t, M, al)[0]
                    for end in ('low', 'high'):
                        R, case = L.proof_rectangle3(dg, q0, end, ell)
                        key = ('T3', q0, t)
                        r = tot.setdefault(key, [0, 0, 0, 0, 0, 0])
                        r[0] += 1
                        if R is None: r[1] += 1; print('FAIL', M, x, q0, t, end, case); continue
                        if not L.matched_ok3(dg, R, 20, rng): r[2] += 1
                        C, nsol, bad, nexc, first = L.lemmaR_count(R)
                        r[3] += nsol; r[4] += bad; r[5] += (1 if first else 0)
    for tau in (1, 2, 4, 5, 7, 8, 10, 13, 14, 17, 20, 22):
        for sg in (1, -1):
            for x in L.class1_digits(M, 1, sg * tau):
                dg = L.Dig1(M, x, E)
                lam, lam3, Dt, gt = L.geomA1(tau, M, al)
                for end in ('low', 'high'):
                    R, case = L.proof_rectangle1(dg, end, lam, lam3)
                    key = ('T1', 1, tau)
                    r = tot.setdefault(key, [0, 0, 0, 0, 0, 0])
                    r[0] += 1
                    if R is None: r[1] += 1; print('FAIL', M, x, tau, end, case); continue
                    C, nsol, bad, nexc, first = L.lemmaR_count1(R)
                    r[3] += nsol; r[4] += bad; r[5] += (1 if first else 0)
for k in sorted(tot): print(k, 'digit-ends %d, no rectangle %d, matched fails %d, solutions %d, false %d, with a real collision %d' % tuple(tot[k]))
print('time %.1f' % (time.time() - t0))
