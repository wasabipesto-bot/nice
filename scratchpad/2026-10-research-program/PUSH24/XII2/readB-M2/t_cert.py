# Lemma B' re-run (own code): for prime P = 1 mod 3, M = 2P, each omega, each R6 slope, each box: the set
# {V^-1 zbar mod M} over the box has largest cyclic gap <= N_w = #(I cap Z), I = (0.002M, 0.29M). All points used.
import sys
sys.path.insert(0, sys.argv[1])
from rb import *
P_lo, P_hi, every = int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])
primes = [P for P in range(P_lo | 1, P_hi, 2) if P % 3 == 1 and is_prime(P)][::every]
worst = 0; fails = 0; n = 0
for P in primes:
    M = 2 * P
    Nw = sum(1 for j in range(0, M) if 1000 * j > 2 * M and 100 * j < 29 * M)
    ws = [w for w in range(2, P) if (w * w + w + 1) % P == 0]
    assert len(ws) == 2
    ks = [k for k in range(1, M) if 100 * k > 15 * M and 100 * k < 29 * M]
    boxes = {'H1': (lambda k: -k*k + 4*k - 2, 5, 285), 'H2': (lambda k: -k*k + 4*k - 2, 610, 900),
             'L': (lambda s: -s*s - 4*s - 2, 715, 960)}
    for w in ws:
        slopes = {w % P}
        for t in (1, -1):
            slopes.add((2*t + (2*t - 1) * w) % P); slopes.add(((2*t - 1) + 2*t*w) % P)
        for vp in slopes:
            vint = vp if vp % 2 == 1 else vp + P       # odd lift mod 2P
            assert vint % 2 == 1 and vint % P == vp and vp != 0
            vinv = pow(vint, -1, M)
            for name, (f, zl, zh) in boxes.items():
                pts = sorted({(vinv * z) % M for z in (f(k) % M for k in ks) if 1000 * z > zl * M and 1000 * z < zh * M})
                gap = max([pts[i + 1] - pts[i] for i in range(len(pts) - 1)] + [pts[0] + M - pts[-1]])
                n += 1; worst = max(worst, gap / M)
                if gap > Nw: fails += 1; print('FAIL', P, w, vp, name, gap, Nw); sys.stdout.flush()
print('primes', len(primes), 'from', primes[0], 'to', primes[-1], 'cases', n, 'fails', fails, 'worst gap/M', round(worst, 4), 'Nw/M ~', round(Nw / M, 4))
