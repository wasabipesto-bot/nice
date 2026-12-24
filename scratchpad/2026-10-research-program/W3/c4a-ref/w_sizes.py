"""Referee's test of Propositions W'' (kappa = 0) and W''' (kappa = 1) and of the Remark on the length interval.

For each base b and each a in 1..b-1: build x0 (least multiple of b^h with (W2)'s lower end), search y0 in
[y_s, y_t] and an integer k with k + (a+1/4)/b <= psi(x0,y0) <= k + (a+1/2)/b (the proposition's step (3)),
take I, J from the proposition's formulas, and check EXACTLY (integer arithmetic) the hypotheses of Theorem W':
x0, x1 = x0 + (I-1) b^h multiples of b^h in [U/b, U) with (W2); y1 = y0 + J - 1 < B; k + a/b <= psi(x0,y0);
psi(x1,y1) < k + (a+1)/b.  Then, with the referee's transcription ref_pinned.py, check at the four corners:
a = first entry of commonTop of the squares, a = cube digit at L+s-1, JoinPasses false.
Remark: at the corners, len(n^2)+len(n^3) for the four residue classes of b mod 5 and the stated a-conditions.
Usage: python3 -I w_sizes.py kappa b1 b2 ...
"""
import sys, os
from math import isqrt
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import ref_pinned as R


def ceil_div(p, q):
    return -((-p) // q)


def run(b, kappa):
    L = R.root_len(b); s = L // 2; e = L - 2 * s
    h = (s + e + 1) // 2; g = (s + e) // 2
    U = b ** (s + e); B = b ** s; N = b ** (L + s); H = b ** h
    # I, J by the proposition's formulas (floor of real numbers b^(r)/c with r a multiple of 1/4: exact via 4th roots)
    def floor_pow_over(num4, den):  # floor(b^(num4/4) / den)
        # largest m with (m*den)^4 <= b^num4  (num4 may be negative -> 0)
        if num4 < 0:
            return 0
        lo, hi = 0, 1
        while (hi * den) ** 4 <= b ** num4:
            hi *= 2
        while lo + 1 < hi:
            m = (lo + hi) // 2
            if (m * den) ** 4 <= b ** num4:
                lo = m
            else:
                hi = m
        return lo
    if kappa == 0:
        I = floor_pow_over(4 * g - 6, 108)
        J = floor_pow_over(2 * s - 5, 72)
    else:
        I = floor_pow_over(4 * g - 8, 108)
        J = floor_pow_over(2 * s - 6, 72)
    exps = 2 * L - 1 - kappa
    def w2(x):
        return a * b ** exps <= (x * B) ** 2 and (x * B + B - 1) ** 2 < (a + 1) * b ** exps
    def psi_num(x, y):  # psi = psi_num / N
        return 3 * x * y * y * B + y ** 3
    out = []
    for a in range(1, b):
        # x0: least multiple of b^h with x >= U sqrt(a/b) (kappa 0) or x >= U sqrt(a)/b (kappa 1)
        if kappa == 0:
            t = isqrt(U * U * a // b)  # candidate; adjust to least integer x with x^2 * b >= U^2 a
            while t * t * b >= U * U * a and t > 0:
                t -= 1
            while t * t * b < U * U * a:
                t += 1
        else:
            t = isqrt(U * U * a // (b * b))
            while t * t * b * b >= U * U * a and t > 0:
                t -= 1
            while t * t * b * b < U * U * a:
                t += 1
        x0 = ceil_div(t, H) * H
        # y-range of step (3)
        if kappa == 0:
            ys = isqrt(B - 1) + 1 if s % 2 else b ** (s // 2)  # ceil(b^(s/2))
            if s % 2 == 0:
                ys = b ** (s // 2)
            else:
                ys = isqrt(b ** s)
                if ys * ys < b ** s:
                    ys += 1
            # y_t = ceil(2 b^(s/2+1/4)): least m with m^4 >= 16 b^(2s+1)
            target4 = 16 * b ** (2 * s + 1)
        else:
            if s % 2 == 0:
                ys = b ** (s // 2)
            else:
                ys = isqrt(b ** s)
                if ys * ys < b ** s:
                    ys += 1
            target4 = 16 * b ** (2 * s + 2)  # (2 b^(s/2+1/2))^4
        m = isqrt(isqrt(target4))
        while m ** 4 < target4:
            m += 1
        while m > 0 and (m - 1) ** 4 >= target4:
            m -= 1
        yt = m
        # search y0 in [ys, yt], integer k: k + (a+1/4)/b <= psi <= k + (a+1/2)/b ; psi(x0, .) is increasing
        p_lo = psi_num(x0, ys); p_hi = psi_num(x0, yt)
        k = (p_lo * 4 * b) // (N * 4 * b) - 1
        y0 = None
        while k * N <= p_hi:
            lo_t = (4 * k * b + 4 * a + 1) * N  # 4b * N * (k + (a+1/4)/b)
            # least y in [ys, yt] with 4b*psi_num >= lo_t
            l, r = ys, yt + 1
            while l < r:
                mid = (l + r) // 2
                if 4 * b * psi_num(x0, mid) >= lo_t:
                    r = mid
                else:
                    l = mid + 1
            if l <= yt and 4 * b * psi_num(x0, l) <= (4 * k * b + 4 * a + 2) * N:
                y0 = l
                break
            k += 1
        rec = dict(a=a, I=I, J=J, x0=x0, y0=y0, k=k)
        ok = y0 is not None and I >= 1 and J >= 1
        if ok:
            x1 = x0 + (I - 1) * H; y1 = y0 + J - 1
            hyp = (x0 % H == 0 and U // b <= x0 <= x1 < U and w2(x0) and w2(x1) and y1 < B
                   and (k * b + a) * N <= b * psi_num(x0, y0)
                   and b * psi_num(x1, y1) < (k * b + a + 1) * N)
            rec['hyp'] = hyp
            corners_ok = True
            lams = set()
            for (x, y) in ((x0, y0), (x0, y1), (x1, y0), (x1, y1)):
                ct = R.common_top(b, (x * B) ** 2, (x * B + B - 1) ** 2, s)
                n = x * B + y
                top = R.dig(b, n ** 3, L + s - 1)
                jp = R.join_passes(b, x, y)
                if not (ct and ct[0] == a and top == a and not jp):
                    corners_ok = False
                lams.add(R.length(b, n * n) + R.length(b, n ** 3))
            rec['corners'] = corners_ok
            rec['lams'] = sorted(lams)
        else:
            rec['hyp'] = None
        out.append(rec)
    return out, (L, s, e, h, g)


kappa = int(sys.argv[1])
for b in map(int, sys.argv[2:]):
    recs, (L, s, e, h, g) = run(b, kappa)
    nfail = [r['a'] for r in recs if not (r['hyp'] and r['corners'])]
    # Remark check
    r5 = b % 5
    if kappa == 0:
        cond = (lambda a: a ** 3 >= b) if r5 == 0 else ((lambda a: (a + 1) ** 3 <= b) if r5 == 4 else None)
    else:
        cond = (lambda a: a ** 3 >= b * b) if r5 == 3 else ((lambda a: (a + 1) ** 3 <= b * b) if r5 == 2 else None)
    rem_bad = []; rem_admitted = []; lam_eq_b_other = []
    for r in recs:
        if r['hyp'] is None:
            continue
        inA_len = (r['lams'] == [b])
        if cond is not None and cond(r['a']):
            rem_admitted.append(r['a'])
            if not inA_len:
                rem_bad.append(r['a'])
        elif inA_len:
            lam_eq_b_other.append(r['a'])
    I = recs[0]['I']; J = recs[0]['J']
    print(f"kappa={kappa} b={b} b%5={r5} L={L} s={s} e={e} h={h} g={g} I={I} J={J} "
          f"a_failing={nfail} remark_admitted={len(rem_admitted)} remark_violations={rem_bad} "
          f"len_ok_but_not_admitted={lam_eq_b_other}", flush=True)
