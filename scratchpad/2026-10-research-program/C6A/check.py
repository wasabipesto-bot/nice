# C6A machine checks (PROOF.md). Usage: check.py [sections]   (default: all). Output: check.out
# Every check is exact integer arithmetic. Long sections (B, C, E at the larger k) were run on eventeo.
import sys, os, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from c6a_lib import *
from union import gap_union, gap_union_slow, W2, W3
from union2 import gap_union_fast
from lanebound import canonical, lane_bound, jcanon

secs = sys.argv[1] if len(sys.argv) > 1 else "ABCDEFG"
t00 = time.time()

def members(k, smax=None):
    for j in valid_js(k):
        try:
            P = setup(k, j, a_num=16, c_num=28, den=360)
        except AssertionError:
            continue
        if smax is not None and P['s'] > smax: continue
        yield P

def digs(x, k):
    st = format(x, 'b'); st = '0' * ((-len(st)) % k) + st
    L_ = len(st) // k
    return [int(st[(L_ - 1 - i) * k:(L_ - i) * k], 2) for i in range(L_)]

if 'A' in secs:
    # Lemma 1.1 facts and Lemma 1.2 (n in I_b): the inequalities used, for every admissible k in [9, 2000]
    bad = 0; cnt = 0; nomember = []
    for k in range(9, 2001):
        if k % 4 == 0: continue
        b = 1 << k; p = b - 1
        mu, gam = (5, 9) if k % 2 else (15, 3)
        js = valid_js(k)
        assert js and all((x - js[0]) % 4 == 0 for x in js)
        for j in js[:3]:
            m = mu << j; F = (p - gam * (1 << (k - j))) // 5
            if k % 2: assert (m * F + 9) % p == 0
            else: assert m * F % 3 == 0 and (m * F // 3 + 3) % p == 0 and F % 3 == 0 and p % 3 == 0
        # head inequalities of Lemma 1.2 (t = 1/5, 3/5, 2/5): with c = floor(b^t)
        t = {1: (1, 5), 2: (3, 5), 3: (2, 5)}[k % 4]
        c = iroot(b ** t[0], t[1])
        if k % 4 == 1:
            ok = c * p * p >= b * b and (c + 2) ** 3 < b and (c + 2) ** 2 < b
        elif k % 4 == 3:
            ok = c ** 3 * p ** 6 >= b ** 7 and (c + 2) ** 2 < b and (c + 2) ** 3 < b * b
        else:
            ok = c ** 2 * p ** 4 >= b ** 5 and (c + 2) ** 2 < b * b and c ** 3 * p ** 6 >= b ** 7 and (c + 2) ** 3 < b * b
        cnt += 1
        if not ok: bad += 1
    print(f"A1 arithmetic (mF = -9 / mF/3 = -3, 3 | F, J-classes) and head inequalities of Lemma 1.2: "
          f"{cnt} admissible k in [9, 2000], {bad} failures")
    # n in I_b and o >= 0 by big integers for every member with k <= 19
    tot = 0; okc = 0
    for k in range(9, 20):
        if k % 4 == 0: continue
        for P in members(k):
            n = make_n(P); k_ = P['k']
            l2 = (2 * n.bit_length() + 2) // k_
            ln2 = (( n * n).bit_length() + k_ - 1) // k_; ln3 = ((n ** 3).bit_length() + k_ - 1) // k_
            tot += 1; okc += (ln2 + ln3 == P['b'] and P['o'] >= 0)
    print(f"A2 n in I_b (big integers), all members (every j with s >= 2), 9 <= k <= 19: {okc}/{tot}")

if 'B' in secs:
    # Lemma 2.1-2.3: prefix residues from an independent Kronecker cube/square, every member with s <= 25000, k <= 27
    tot = 0; bad = 0; mem = 0
    for k in range(9, 28):
        if k % 4 == 0: continue
        for P in members(k, smax=25000):
            p, s, m, b = P['p'], P['s'], P['m'], P['b']
            A = A_coeffs(P); assert all(x > 0 for x in A)
            M3 = p ** 3; W3l = prefixes(kron_pow(A, 3, M3), pow(b, m, M3), M3, 3 * s + 1)
            M2 = p * p; W2l = prefixes(kron_pow(A, 2, M2), pow(b, m, M2), M2, 2 * s + 1)
            bad += sum(1 for t in range(3 * s) if W3l[t] != predicted_W3(P, t))
            bad += sum(1 for t in range(2 * s) if W2l[t] != predicted_W2(P, t))
            bad += (W3l[3 * s] != 0) + (W2l[2 * s] != 0)
            tot += 5 * s; mem += 1
    print(f"B  prefix residues (Lemmas 2.2, 2.3, incl. d = S - a - c with S = V^2/3 - 3s - 1): {mem} members, "
          f"{tot} residues, {bad} mismatches")

if 'C' in secs:
    # Lemmas 3.1-3.3 and 4.1: digit formulas against real digits on every used position; the largest distance above a
    # site at which any formula fails (all rows); the margins of Lemma 3.2 at every used position
    tot = 0; bad = 0; worst3 = -1; worst2 = -1; mem = 0; minmarg3 = None; minmarg2 = None
    for k in range(9, 20):
        if k % 4 == 0: continue
        for P in members(k):
            p, s, m, b, E, k_ = P['p'], P['s'], P['m'], P['b'], P['E'], P['k']
            n = make_n(P); d2 = digs(n * n, k_); d3 = digs(n ** 3, k_)
            S3 = sites(P, 3); S2 = sites(P, 2)
            for a_ in range(3):
                X = excluded_rows(P, 3, a_, W3)
                for i in range(s):
                    for r in range(m):
                        pos = 3 * E - (a_ * s + i) * m - 1 - r
                        f = cube_digit_formula(P, a_, i, r)
                        dist = 0
                        while pos - dist not in S3: dist += 1
                        if f != d3[pos]: worst3 = max(worst3, dist)
                        if r not in X:
                            assert dist >= W3
                            tot += 1; bad += (f != d3[pos])
                            # margin: 1 - frac(b x / p^3) in units of 1/p
                            W = predicted_W3(P, a_ * s + i); x = W * pow(b, r, p ** 3) % p ** 3
                            mg = (p ** 3 - (b * x) % p ** 3) * p / p ** 3
                            minmarg3 = mg if minmarg3 is None else min(minmarg3, mg)
            for h_ in range(2):
                X = excluded_rows(P, 2, h_, W2)
                for i in range(s):
                    W = predicted_W2(P, h_ * s + i)
                    for r in range(m):
                        pos = 2 * E - (h_ * s + i) * m - 1 - r
                        f = square_digit_formula(P, h_, i, r)
                        dist = 0
                        while pos - dist not in S2: dist += 1
                        if f != d2[pos]: worst2 = max(worst2, dist)
                        if r not in X:
                            x = W * pow(b, r, p * p) % (p * p)
                            if h_ == 1 and (x // p) == 0: continue
                            assert dist >= W2
                            tot += 1; bad += (f != d2[pos])
                            mg = (p * p - (b * x) % (p * p)) * p * p / ((p - 1) * p * p)
                            minmarg2 = mg if minmarg2 is None else min(minmarg2, mg)
            mem += 1
    print(f"C  digit formulas vs real digits, all members 9 <= k <= 19 ({mem}): {bad} mismatches on {tot} used positions; "
          f"largest failing distance above a site: cube {worst3} (< w3 = {W3}), square {worst2} (< w2 = {W2}); "
          f"smallest margin: cube {minmarg3:.4f}/p (claim >= 1/6), square {minmarg2:.4f}*(p-1)/p^2 (claim >= 1)")

if 'D' in secs:
    # Lemma 3.2 window conditions and the X1 ranges, canonical members 27 <= k <= 2000 and all members k <= 26
    bad = 0; cnt = 0
    for k in range(9, 2001):
        if k % 4 == 0: continue
        Ps = list(members(k)) if k <= 26 else [canonical(k)]
        for P in Ps:
            if P is None: continue
            p, s, m, b, c = P['p'], P['s'], P['m'], P['b'], P['cstar']
            ok = 10 * (s + 1 + 2 * c) < 4 * b                 # window condition (cube and square)
            ok &= 1 + P['v0'] + m <= p and 1 + P['v2'] + m <= p  # thirds 0, 2: X1 = v + r, no wrap, X0 + X1 < p
            ok &= 6 * (P['v0'] + m + 1) <= 5 * p and 6 * (P['v0'] + P['v2'] + 2) >= p   # margins p^2/6 (Lemma 3.2)
            ok &= P['v1c'] - 2 * (m - 1) >= 2
            ok &= P['o'] >= 0 and P['z'] >= 1
            cnt += 1; bad += (not ok)
    print(f"D  window/margin/range conditions of Lemmas 1.1, 3.2, 4.1: {cnt} members, {bad} failures")

if 'E' in secs:
    # G: column computation (union.py) = lane computation (union2.py) = position by position; G <= D (k <= 19)
    cnt = 0; bad = 0; badD = 0
    for k in range(9, 24):
        if k % 4 == 0: continue
        for P in members(k):
            g1 = gap_union(P)['G']; g2 = gap_union_fast(P)['G']
            g3 = gap_union_slow(P)['G'] if P['s'] * P['m'] < 3_000_000 else g1
            cnt += 1; bad += not (g1 == g2 == g3)
            if k <= 19:
                n = make_n(P); D = len(set(digs(n * n, k)) | set(digs(n ** 3, k)))
                badD += (g1 > D)
    print(f"E  G by columns = by lanes = by positions: {cnt} members (9 <= k <= 23), {bad} disagreements; G <= D: {badD} failures")

if 'F' in secs:
    # Lemma 5.4: hypotheses H and L <= G for the canonical members 25 <= k <= 35; L >= 3b/4 for 29 <= k <= 2000
    out = []
    for k in range(25, 36):
        if k % 4 == 0: continue
        P = canonical(k); L = lane_bound(P)['L']; G = gap_union_fast(P)['G']
        out.append(f"k={k}: L/b={L/P['b']:.5f} <= G/b={G/P['b']:.5f}: {L <= G}")
    print("F1 " + "; ".join(out))
    bad = []; minr = 9
    for k in range(29, 2001):
        if k % 4 == 0: continue
        P = canonical(k)
        try:
            L = lane_bound(P)['L']
        except AssertionError:
            bad.append(k); continue
        if 4 * L < 3 * P['b']: bad.append(k)
        minr = min(minr, L / P['b'])
    print(f"F2 lane bound L(k) >= 3b/4 with hypotheses H1, H2 checked, every admissible 29 <= k <= 2000: "
          f"failures {bad}; min L/b = {minr:.5f}")

if 'G' in secs:
    from asym import ideal_stats
    ov, touching, mingap, same_gap = ideal_stats()
    print(f"G1 ideal configuration: square-cube overlap {ov} U = p/6, contact pairs {len(touching)}, other gaps >= {mingap} U, "
          f"gaps within a third / between square lanes >= {same_gap} U")
    # the final inequality of Theorem 7.1 for x = m / b^(1/3) at the two ends and every canonical k in [42, 2000]
    bad = []
    for k in range(42, 2001):
        if k % 4 == 0: continue
        P = canonical(k); b, s, m = P['b'], P['s'], P['m']
        assert 216 * m ** 3 >= b and 27 * m ** 3 < 512 * b and 5 * m * s <= b
        eta = 3 * m * m + 5 * s + 5 * m + 7
        if not (12 * (45 * b // m + 1 + 342 * s + 162 * m * m + 279 * m + 438) <= b - 10 and 180 * (2 * eta + 2) < b - 1):
            bad.append(k)
    print(f"G2 inequalities of Theorem 7.1 at every admissible 42 <= k <= 2000: failures {bad}")

print(f"[total {time.time() - t00:.0f}s]")
