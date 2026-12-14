"""Referee A, PR 14: exact tests of PROOF.md section 2 on real words (own code, stdlib only).

For words made of k constant intervals with arbitrary short gaps, prefix and suffix:
 (a) the telescoping identity m*n = sum_j (a_{j+1}-a_j) b^{L-j};
 (b) the sparse expansion (mn)^p = sum Z_e b^e equals the integer;
 (c) on every trimmed gap (2p+1 dropped at the low end, clusters removed) the model digit
     d = floor((m+1) {F_p/m}) equals the actual digit of n^p, except at zero phase (actual 0 or m);
 (d) the top gap's coefficient X equals x^p, x = first retained digit (even when x = 0 and the word's
     leading digit is in the prefix).
"""
import random, sys
from math import gcd

def digits(n, b):
    out = []
    while n:
        n, r = divmod(n, b)
        out.append(r)
    return out  # low end first

def sparse_pow(coef, p):
    res = {0: 1}
    for _ in range(p):
        nxt = {}
        for e1, c1 in res.items():
            for e2, c2 in coef.items():
                nxt[e1 + e2] = nxt.get(e1 + e2, 0) + c1 * c2
        res = nxt
    return res  # keep zero coefficients (potential terms)

def run(seed, b, k, maxgap):
    rnd = random.Random(seed)
    m = b - 1
    L = -(-b // 5)
    # choose k intervals with gaps between them; prefix possibly nonempty; first retained digit maybe 0
    while True:
        gaps = [rnd.randint(0, maxgap) for _ in range(k + 1)]
        if gaps[0] == 0 and rnd.random() < 0.7:
            gaps[0] = rnd.randint(1, maxgap)
        rest = L - sum(gaps)
        if rest < 3 * k:
            continue
        cuts = sorted(rnd.sample(range(1, rest), k - 1))
        lens = [c2 - c1 for c1, c2 in zip([0] + cuts, cuts + [rest])]
        if min(lens) >= 1:
            break
    word = []
    xs = []
    for idx in range(k):
        word += [rnd.randrange(b) for _ in range(gaps[idx])]
        x = rnd.choice([0, 0, rnd.randrange(b), m]) if idx == 0 else rnd.randrange(b)
        if idx == 0 and gaps[0] == 0:
            x = rnd.randrange(1, b)
        if idx > 0 and rnd.random() < 0.2:
            x = xs[-1]
        xs.append(x)
        word += [x] * lens[idx]
    word += [rnd.randrange(b) for _ in range(gaps[k])]
    if word[0] == 0:
        word[0] = rnd.randrange(1, b)  # root must have length L
    a = [0] + word + [0]  # a_0 .. a_{L+1}
    n = 0
    for dgt in word:
        n = n * b + dgt
    coef = {}
    for j in range(0, L + 1):
        c = a[j + 1] - a[j]
        if c:
            coef[L - j] = coef.get(L - j, 0) + c
    assert sum(cf * b**e for e, cf in coef.items()) == m * n, "telescoping"
    # cluster index sets: change indices j in [s, t] for each gap (inclusive of boundary changes)
    pos = 0
    clusters = []  # high-end change indices
    starts = []
    for idx in range(k):
        g0 = pos
        pos += gaps[idx]
        starts.append(pos)
        clusters.append((g0, pos))  # changes g0..pos (change at pos = into the run)
        pos += lens[idx]
    clusters.append((pos, L))
    # exponent clusters for mn: e = L - j
    ecl = [(L - hi, L - lo) for lo, hi in clusters]
    stats = dict(pos=0, diff=0, diff_nonzero_phase=0, top_ok=0, top_bad=0)
    for p in (2, 3):
        Z = sparse_pow({e: 0 for lo, hi in ecl for e in range(lo, hi + 1)} | coef, p)
        # note: entries with zero coefficient are kept as potential exponents
        assert sum(cf * b**e for e, cf in Z.items()) == (m * n) ** p, "power"
        # exponent clusters for the power: sums of p clusters
        sums = set()
        def rec(depth, lo, hi):
            if depth == p:
                sums.add((lo, hi)); return
            for l2, h2 in ecl:
                rec(depth + 1, lo + l2, hi + h2)
        rec(0, 0, 0)
        iv = sorted(sums) + [(0, 0), (p * L, p * L)]
        merged = []
        for lo, hi in sorted(iv):
            if merged and lo <= merged[-1][1] + 1:
                merged[-1][1] = max(merged[-1][1], hi)
            else:
                merged.append([lo, hi])
        actual = digits(n ** p, b)
        actual += [0] * (p * L - len(actual))
        es = sorted(Z.items())
        for (l1, h1), (l2, h2) in zip(merged, merged[1:]):
            above = [(e, cf) for e, cf in es if e > h1]
            assert all(e >= l2 for e, cf in above)
            X = sum(cf for e, cf in above)
            W = sum(e * cf for e, cf in above)
            S2 = sum(e * e * cf for e, cf in above)
            for i in range(h1 + 2 * p + 1, l2):
                if p == 2:
                    num = X + m * (W - (i + 1) * X); den = m * m
                else:
                    c = i + 1
                    P2 = S2 - (2 * c + 1) * W + c * (c + 1) * X
                    assert P2 % 2 == 0
                    P = P2 // 2
                    num = P * m * m + (W - (i + 1) * X) * m + X; den = m ** 3
                r = num % den
                d = (m + 1) * r // den
                stats['pos'] += 1
                if d != actual[i]:
                    stats['diff'] += 1
                    if r != 0 or actual[i] not in (0, m):
                        stats['diff_nonzero_phase'] += 1
            # top gap: the highest merged gap
        if len(merged) < 2:
            continue
        top_lo, top_hi = merged[-2][1], merged[-1][0]
        if top_hi - top_lo > 2 * p + 2:
            i = top_hi - 1
            X = sum(cf for e, cf in es if e > i)
            if X == xs[0] ** p:
                stats['top_ok'] += 1
            else:
                stats['top_bad'] += 1
                # the top gap is the first-run gap only when the first run exceeds (p-1)*prefix + cluster widths
                if lens[0] - (p - 1) * gaps[0] > 2 * p + 2 and top_hi - top_lo > 2 * p + 2 and p * L - top_hi <= p * gaps[0] + 1:
                    stats['top_bad_real'] = stats.get('top_bad_real', 0) + 1
                    print('BAD', b, k, p, gaps, lens, xs, X, file=sys.stderr)
    return stats, xs[0], gaps[0]

if __name__ == '__main__':
    tot = {}
    zero_first = 0
    cases = 0
    for b in (101, 211, 360, 541, 721, 1001):
        for k in (1, 2, 3, 4):
            for s in range(6):
                st, x0, g0 = run(1000 * b + 10 * k + s, b, k, 4)
                cases += 1
                zero_first += (x0 == 0 and g0 > 0)
                for kk, v in st.items():
                    tot[kk] = tot.get(kk, 0) + v
    print('words', cases, 'with prefix and zero first retained digit', zero_first)
    print(tot)
