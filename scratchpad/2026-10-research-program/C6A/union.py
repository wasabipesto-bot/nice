# Exact size of the proved digit set G(k) = (square digits on used positions) U (cube digits on used positions),
# computed from the column/row structure (PROOF Lemmas 2.2-2.4) in O(m log m + s/m*...) operations, without
# enumerating positions. G(k) <= D(n_k). Also a slow position-by-position version for cross-checks.
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from c6a_lib import *

W2, W3 = 6, 9

# A "piece" is (lo, hi, par): integers x with lo <= x <= hi and (par is None or x % 2 == par); 0 <= lo, hi <= p.

def split_mod(lo, hi, p):
    """[lo, hi] with integers taken mod p (hi - lo < p) -> list of (lo', hi') inside [0, p-1]."""
    lo2 = lo % p; hi2 = lo2 + (hi - lo)
    if hi2 < p:
        return [(lo2, hi2, 0)]
    return [(lo2, p - 1, 0), (0, hi2 - p, hi2 - p - (hi2 - lo2) )]  # third entry unused


def col_pieces_lambda1(x, s, p):
    """{(x + i) mod p : 0 <= i < s} as pieces in [0, p-1]."""
    out = []
    if x + s - 1 < p:
        out.append((x, x + s - 1, None))
    else:
        out.append((x, p - 1, None)); out.append((0, x + s - 1 - p, None))
    return out


def col_pieces_lambdam2(x, s, p):
    """{(x - 2i) mod p : 0 <= i < s} as parity pieces in [0, p-1] (p odd: wrapping flips parity)."""
    lo = x - 2 * (s - 1)
    if lo >= 0:
        return [(lo, x, x % 2)]
    # i with x - 2i >= 0: i <= x//2 ; remaining values x - 2i + p for i > x//2
    out = [(x % 2, x, x % 2)]
    i1 = x // 2 + 1
    top = x - 2 * i1 + p
    bot = lo + p
    out.append((bot, top, top % 2))
    return out


def apply_threshold(pieces, theta):
    """digit = y + [y >= theta]."""
    out = []
    for lo, hi, par in pieces:
        if hi < theta:
            out.append((lo, hi, par))
        elif lo >= theta:
            out.append((lo + 1, hi + 1, None if par is None else 1 - par))
        else:
            # split
            if par is None:
                out.append((lo, theta - 1, None)); out.append((theta + 1, hi + 1, None))
            else:
                a_hi = theta - 1 if (theta - 1) % 2 == par else theta - 2
                b_lo = theta if theta % 2 == par else theta + 1
                if a_hi >= lo: out.append((lo, a_hi, par))
                if b_lo <= hi: out.append((b_lo + 1, hi + 1, 1 - par))
    return out


def to_index_intervals(pieces, pi):
    """pieces -> intervals of indices t with x = 2t + pi covered."""
    iv = []
    for lo, hi, par in pieces:
        if par is not None and par != pi:
            continue
        a = (lo - pi + 1) // 2
        b = (hi - pi) // 2
        if a <= b:
            iv.append((a, b))
    return iv


def merge(iv):
    iv.sort()
    out = []
    for a, b in iv:
        if out and a <= out[-1][1] + 1:
            if b > out[-1][1]:
                out[-1][1] = b
        else:
            out.append([a, b])
    return out


def size(merged):
    return sum(b - a + 1 for a, b in merged)


def intersect_size(A, B):
    """|A cap B| for merged interval lists."""
    i = j = 0; tot = 0
    while i < len(A) and j < len(B):
        lo = max(A[i][0], B[j][0]); hi = min(A[i][1], B[j][1])
        if lo <= hi: tot += hi - lo + 1
        if A[i][1] < B[j][1]: i += 1
        else: j += 1
    return tot


def cube_pieces(P, w3=W3):
    p, s, m = P['p'], P['s'], P['m']
    allp = []
    nused = 0
    per_third = []
    for a_ in range(3):
        u, v, w0, lam = third_consts(P, a_)
        X = excluded_rows(P, 3, a_, w3)
        pcs_a = []
        for r in range(m):
            if r in X: continue
            nused += s
            X1 = (v + r * u) % p
            phi = r * v + (r * (r - 1) // 2) * u + (v + r * u) // p
            x = (w0 + phi) % p
            theta = p - X1 - (1 if u + X1 >= p else 0)
            pcs = col_pieces_lambda1(x, s, p) if lam == 1 else col_pieces_lambdam2(x, s, p)
            pcs_a.extend(apply_threshold(pcs, theta))
        per_third.append(pcs_a)
        allp.extend(pcs_a)
    return allp, nused, per_third


def square_pieces(P, w2=W2):
    """Square digits on used positions, as pieces (row by row; fine for the sizes used here)."""
    p, s, m = P['p'], P['s'], P['m']
    out = []; nused = 0
    for h_ in range(2):
        X = excluded_rows(P, 2, h_, w2)
        used_r = sorted(set(range(m)) - X)
        # runs of consecutive used rows
        runs = []
        for r in used_r:
            if runs and r == runs[-1][1] + 1: runs[-1][1] = r
            else: runs.append([r, r])
        for i in range(s):
            W = predicted_W2(P, h_ * s + i)
            u, y = W % p, W // p
            for r0, r1 in runs:
                nused += r1 - r0 + 1
                if u == 1:
                    lo, hi = y + r0, y + r1
                else:
                    lo, hi = y - r1, y - r0
                lo %= p; hi = lo + (r1 - r0)
                segs = [(lo, hi)] if hi < p else [(lo, p - 1), (0, hi - p)]
                for a, b in segs:
                    if u == 1:   # digit = X1 + [X1 = p-1]
                        if b == p - 1:
                            if a <= p - 2: out.append((a, p - 2, None))
                            out.append((p, p, None))
                        else:
                            out.append((a, b, None))
                    else:        # digit = X1 + [X1 >= 1]; the position with X1 = 0 is not used (PROOF Lemma 2.2)
                        if a == 0:
                            nused -= 1
                            if b >= 1: out.append((2, b + 1, None))
                        else:
                            out.append((a + 1, b + 1, None))
    return out, nused


def gap_union(P, w2=W2, w3=W3, detail=False):
    cp, ncube, per_third = cube_pieces(P, w3)
    sp, nsq = square_pieces(P, w2)
    res = {}
    tot = 0; totC = 0; totS = 0
    for pi in (0, 1):
        C = merge(to_index_intervals(cp, pi))
        S = merge(to_index_intervals(sp, pi))
        U = merge([tuple(x) for x in C] + [tuple(x) for x in S])
        tot += size(U); totC += size(C); totS += size(S)
    res.update(G=tot, C=totC, S=totS, ncube=ncube, nsq=nsq)
    if detail:
        res['thirds'] = []
        for pcs in per_third:
            res['thirds'].append(sum(size(merge(to_index_intervals(pcs, pi))) for pi in (0, 1)))
    return res


def gap_union_slow(P, w2=W2, w3=W3):
    """Position by position (formulas of Lemma 2.3), for small k only."""
    p, s, m = P['p'], P['s'], P['m']
    vals = set(); C = set(); S = set()
    for a_ in range(3):
        X = excluded_rows(P, 3, a_, w3)
        for i in range(s):
            for r in range(m):
                if r not in X: C.add(cube_digit_formula(P, a_, i, r))
    for h_ in range(2):
        X = excluded_rows(P, 2, h_, w2)
        for i in range(s):
            for r in range(m):
                if r not in X:
                    if h_ == 1 and (predicted_W2(P, s + i) // p - r) % p == 0: continue
                    S.add(square_digit_formula(P, h_, i, r))
    return dict(G=len(C | S), C=len(C), S=len(S))


if __name__ == "__main__":
    k = int(sys.argv[1]); j = int(sys.argv[2])
    P = setup(k, j)
    r = gap_union(P, detail=True)
    print(k, j, P['m'], P['s'], r, r['G'] / P['b'])
    if len(sys.argv) > 3:
        print(gap_union_slow(P))
