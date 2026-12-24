"""Referee's random test of Lemma W and of its corollary W(x,y) = floor(B*frac(psi)) for b^h | x,
with the referee's transcription. Prefixes x: random multiples of b^h in [U/b, U); a, kappa read off (xB)^2;
(W2) tested exactly; suffixes y: random, plus y chosen to satisfy (W3) by bisection (psi increasing in y).
Usage: python3 -I lemma_w_ref.py SEED NX NY b1 b2 ...
"""
import sys, os, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import ref_pinned as R

seed, NX, NY = map(int, sys.argv[1:4])
rng = random.Random(seed)
for b in map(int, sys.argv[4:]):
    L = R.root_len(b); s = L // 2; e = L - 2 * s
    h = (s + e + 1) // 2
    U = b ** (s + e); B = b ** s; N = b ** (L + s); H = b ** h
    lo = -(-(U // b) // H); hi = (U - 1) // H
    if lo > hi:
        print(f"b={b}: no multiple of b^h in range"); continue
    tested = 0; w3 = 0; viol = 0; corviol = 0; w2cnt = 0
    for _ in range(NX):
        x = rng.randint(lo, hi) * H
        X2lo, X2hi = (x * B) ** 2, (x * B + B - 1) ** 2
        l = R.length(b, X2lo)
        kappa = 2 * L - l
        a = X2lo // b ** (l - 1)
        w2 = kappa in (0, 1) and a * b ** (2 * L - 1 - kappa) <= X2lo and X2hi < (a + 1) * b ** (2 * L - 1 - kappa)
        ys = [rng.randrange(B) for _ in range(NY)]
        if w2:
            w2cnt += 1
            # add suffixes satisfying (W3) for a few k
            pn = lambda y: 3 * x * y * y * B + y ** 3
            for _ in range(NY):
                k = rng.randint(0, pn(B - 1) // N)
                t = (k * b + a) * N  # want b*pn(y) >= t, least such y
                l2, r2 = 0, B
                while l2 < r2:
                    m = (l2 + r2) // 2
                    if b * pn(m) >= t: r2 = m
                    else: l2 = m + 1
                if l2 < B: ys.append(l2)
        for y in ys:
            n = x * B + y
            num = 3 * x * y * y * B + y ** 3
            frac_num = num % N  # N * frac(psi)
            Wv = (n ** 3 // b ** L) % B
            if Wv != (B * frac_num) // N:
                corviol += 1
            tested += 1
            if w2 and a * N <= b * frac_num < (a + 1) * N:
                w3 += 1
                ct = R.common_top(b, (x * B) ** 2, (x * B + B - 1) ** 2, s)
                if not (ct and ct[0] == a and R.dig(b, n ** 3, L + s - 1) == a and not R.join_passes(b, x, y)):
                    viol += 1
    print(f"b={b} s={s} e={e} h={h} prefixes={NX} with_W2={w2cnt} pairs={tested} with_W3={w3} "
          f"lemmaW_violations={viol} corollary_violations={corviol}", flush=True)
