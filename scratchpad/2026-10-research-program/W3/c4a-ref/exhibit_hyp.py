"""Referee's exact check of Theorem W' hypotheses for the author's seven exhibit rectangles (numbers copied from
C4-PROVE.md section 4.3; I x J from its table; k = 0), plus the pinned JoinPasses (referee transcription) on
2,000 random pairs of each rectangle.  Usage: python3 -I exhibit_hyp.py"""
import sys, os, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import ref_pinned as R
rows = [  # b, kappa, a, I, J, x0, h, y0
 (64, 0, 2, 4215, 5278, 777472966656, 4, 69340),
 (80, 0, 42, 173559, 89274, 1215624806400000, 4, 20219447),
 (100, 0, 52, 34175844, 17583389, 72111025510000000000, 5, 4920401638),
 (120, 0, 62, 8551040761, 4400259890, 6408850993361989632000000, 6, 1466016621663),
 (97, 1, 11, 6247201, 150120347, 2521401183801991113, 5, 9181752343),
 (98, 1, 60, 2940179, 45178507, 6458182399399614240, 5, 14570032152),
 (128, 1, 77, 969470999, 206470107526, 169732496226263291637268480, 7, 85306441310597),
]
rng = random.Random(7)
for b, kappa, a, I, J, x0, h, y0 in rows:
    L = R.root_len(b); s = L // 2; e = L - 2 * s
    assert h == (s + e + 1) // 2
    U = b ** (s + e); B = b ** s; N = b ** (L + s); H = b ** h; k = 0
    ex = 2 * L - 1 - kappa
    w2 = lambda x: a * b ** ex <= (x * B) ** 2 and (x * B + B - 1) ** 2 < (a + 1) * b ** ex
    pn = lambda x, y: 3 * x * y * y * B + y ** 3
    x1 = x0 + (I - 1) * H; y1 = y0 + J - 1
    hyp = (x0 % H == 0 and U // b <= x0 <= x1 < U and w2(x0) and w2(x1) and y1 < B
           and (k * b + a) * N <= b * pn(x0, y0) and b * pn(x1, y1) < (k * b + a + 1) * N)
    # maximality claimed ("as large as the hypotheses allow"): next step outside?
    nxt = (not w2(x1 + H)) or b * pn(x1 + H, y1) >= (k * b + a + 1) * N
    nyt = b * pn(x1, y1 + 1) >= (k * b + a + 1) * N
    passes = 0; lam_ok = 0
    for _ in range(2000):
        x = x0 + rng.randrange(I) * H; y = y0 + rng.randrange(J)
        passes += R.join_passes(b, x, y)
        n = x * B + y
        lam_ok += (R.length(b, n * n) + R.length(b, n ** 3) == b)
    print(f"b={b} kappa={kappa} a={a} hypotheses_W'={hyp} I_maximal={nxt} J_maximal={nyt} "
          f"JoinPasses_true={passes}/2000 len_sum_eq_b={lam_ok}/2000", flush=True)
