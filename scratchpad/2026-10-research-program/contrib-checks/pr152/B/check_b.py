#!/usr/bin/env python3
"""PR 152 referee B: own implementation of the window-ov construction from NOTES.md text,
tested against Dan's definitions (Basic.lean / Statements.lean, transcribed by hand).
Standard library only. Usage: check_b.py DMAX|DMIN-DMAX [RANDOM_D RANDOM_COUNT SEED]
All pairs for d <= DMAX; optionally RANDOM_COUNT random pairs at dimension RANDOM_D."""
import sys, itertools, random
from math import gcd

# ---------- Dan's definitions ----------
def _digits_small(b, x):
    out = []
    while x:
        x, r = divmod(x, b); out.append(r)
    return out
def _digits_pad(b, x, k):              # exactly k digits of x < b^k, divide and conquer
    if k <= 64:
        l = _digits_small(b, x); return l + [0]*(k - len(l))
    h = k // 2
    hi, lo = divmod(x, b**h)
    return _digits_pad(b, lo, h) + _digits_pad(b, hi, k - h)
def ln(b, x):                          # number of base-b digits, by comparison with powers
    if x == 0: return 0
    k = max(1, int(x.bit_length() / b.bit_length()) - 2)
    while b**k <= x: k += 1
    while k > 0 and b**(k-1) > x: k -= 1
    return k
def digits(b, x):                      # Nat.digits, least significant first, [] for 0
    if x == 0: return []
    return _digits_pad(b, x, ln(b, x))
def dig(b, x, i): return x // b**i % b
def low_digits(b, x, k): return _digits_pad(b, x % b**k, k)
def root_len(b): return (b + 3) // 5
def root_bound(b): return (b - 2) // 5 + 1
def in_A(b, n):
    if not n < b ** root_bound(b): return False
    if ln(b, n*n) + ln(b, n**3) != b: return False
    return (n*n + n**3) % (b - 1) == (b*(b-1)//2) % (b - 1)
def common_top(b, u, v, k):
    du, dv = digits(b, u), digits(b, v)
    if len(du) != len(dv): return []
    out = []
    for p, q in zip(reversed(du), reversed(dv)):
        if p != q: break
        out.append(p)
    return out[:k]
def forced_digits(b, x, y, ct_cache):
    s = root_len(b) // 2; B = b**s; n = x*B + y
    if x not in ct_cache:
        ct_cache[x] = (common_top(b, (x*B)**2, (x*B+B-1)**2, s) +
                       common_top(b, (x*B)**3, (x*B+B-1)**3, s))
    return low_digits(b, n*n, s) + low_digits(b, n**3, s) + ct_cache[x]
def join_window(b, x, y):
    s = root_len(b) // 2; n = x*b**s + y
    L = root_len(b)
    W = n**3 // b**L % b**s
    w = [W // b**i % b for i in range(s)] if s < 50 else pad(digits(b, W), s)
    return w
def pad(l, s):
    assert len(l) <= s
    return l + [0]*(s - len(l))
def join_input_ok(b, X, Y):
    s = root_len(b) // 2; L = root_len(b)
    return (len(set(X)) == len(X) and len(set(Y)) == len(Y) and
            all(b**(L-s-1) <= x < b**(L-s) for x in X) and all(y < b**s for y in Y))

# ---------- construction, from NOTES.md lines 38-49 ----------
def params(d):
    c = 10*d + 1
    if c % 3 == 0: c += 2
    m = -(-2*c // 30)
    b = 30*(c*m + 1)
    s = b // 10
    return c, b, s
def encode_x(d, u):
    c, b, s = params(d); B = b**s
    P = sum(u[i] * b**(s-d-2-i) for i in range(d))
    f = b - 1 - b//3 - sum(u) - c - d
    assert 0 <= f < b
    F = f * b**(s-4*d-8)
    return B//3 + P + F
def encode_y(d, v):
    c, b, s = params(d)
    Y = sum(v[i] * b**(d+2+i) for i in range(d)) + (d - sum(v)) * b**(2*d+2)
    return c + Y

def run_dim(d, pairs, log):
    c, b, s = params(d); B = b**s; L = root_len(b)
    S = {c*c + 6*c*i for i in range(1, d+1)}
    # side conditions claimed in NOTES lines 43-44
    side = dict(c_gt_10d=c > 10*d, gcd_bc=gcd(b, c) == 1, b_gt_2c2=b > 2*c*c, b_ge_360=b >= 360,
                s_ge_8d16=s >= 8*d+16, L_eq_2s=L == 2*s, b_div_30=b % 30 == 0, S_size=len(S) == d,
                S_below_b=max(S) < b, c2_lt_b=c*c < b)
    log(f"d={d} c={c} b={b} s={s} L={L} S=[{min(S)}..{max(S)} step {6*c}] side={side}")
    assert all(side.values())
    vecs = list(itertools.product((0, 1), repeat=d))
    X = [encode_x(d, u) for u in vecs]; Y = [encode_y(d, v) for v in vecs]
    log(f"  JoinInput on all 2^d encodings: {join_input_ok(b, X, Y)}")
    # digit layout: digits of x and y are exactly the intended nonoverlapping digits
    for u, x in zip(vecs, X):
        want = {s-1: b//3, s-4*d-8: b-1-b//3-sum(u)-c-d}
        for i in range(d):
            if u[i]: want[s-d-2-i] = 1
        got = {i: t for i, t in enumerate(digits(b, x)) if t}
        assert got == {k: v for k, v in want.items() if v}, ("x layout", u)
    for v, y in zip(vecs, Y):
        want = {0: c, 2*d+2: d - sum(v)}
        for i in range(d):
            if v[i]: want[d+2+i] = 1
        got = {i: t for i, t in enumerate(digits(b, y)) if t}
        assert got == {k: w for k, w in want.items() if w}, ("y layout", v)
    ct = {}
    stats = dict(pairs=0, orth=0, equiv_fail=[], notA=0, nonunit=0, sq12_nonzero=0, joinpasses_true=0,
                 forced_nodup=0, lowdigit_fail=0, threshold_fail=0, digsum_fail=0, mod_b3_fail=0,
                 max_other_digit=0, carry_fail=0)
    for (iu, iv) in pairs:
        u, v = vecs[iu], vecs[iv]; x, y = X[iu], Y[iv]; n = x*B + y
        dot = sum(a*bb for a, bb in zip(u, v))
        stats['pairs'] += 1; stats['orth'] += (dot == 0)
        if sum(digits(b, n)) != b - 1: stats['digsum_fail'] += 1
        if not in_A(b, n): stats['notA'] += 1
        if gcd(n, b) != 1: stats['nonunit'] += 1
        if n % b**3 != c: stats['mod_b3_fail'] += 1
        n2 = n*n
        if dig(b, n2, 1) != 0 or dig(b, n2, 2) != 0: stats['sq12_nonzero'] += 1
        w = join_window(b, x, y)
        assert len(w) == s
        # cross-check window read against Dan's dig at positions L+i (a few positions)
        for i in (0, 1, s-1):
            assert w[i] == dig(b, n**3, L+i)
        avoids = not any(t in S for t in w)
        if avoids != (dot == 0):
            stats['equiv_fail'].append((u, v, dot, w[:8]))
        if w[0] != c*c + 6*c*dot: stats['lowdigit_fail'] += 1
        if (all(t <= c*c for t in w)) != (dot == 0): stats['threshold_fail'] += 1
        stats['max_other_digit'] = max(stats['max_other_digit'], max(w[1:]))
        # carry claim: window equals y^2 + 3H with no carry, i.e. W = y^2 + 3*floor(P y^2 / B)
        Pd = sum(u[i] * b**(s-d-2-i) for i in range(d))
        H = Pd*y*y // B
        W = n**3 // B**2 % B
        if W != y*y + 3*H: stats['carry_fail'] += 1
        fd = forced_digits(b, x, y, ct)
        if len(set(fd)) == len(fd): stats['forced_nodup'] += 1
        jp = in_A(b, n) and len(set(fd)) == len(fd) and not any(t in w for t in fd)
        if jp: stats['joinpasses_true'] += 1
    log(f"  {stats}")
    return stats

def main():
    a = sys.argv[1].split('-'); dmin, dmax = (int(a[0]), int(a[-1])) if len(a) > 1 else (1, int(a[0]))
    out = []
    def log(m):
        print(m, flush=True); out.append(m)
    total_fail = 0
    for d in range(dmin, dmax+1):
        N = 2**d
        st = run_dim(d, [(i, j) for i in range(N) for j in range(N)], log)
        total_fail += len(st['equiv_fail'])
    if len(sys.argv) > 2:
        rd, cnt, seed = int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])
        rng = random.Random(seed); N = 2**rd
        prs = [(rng.randrange(N), rng.randrange(N)) for _ in range(cnt)]
        # bias: also include some forced-orthogonal pairs
        st = run_dim(rd, prs, log)
        total_fail += len(st['equiv_fail'])
    log(f"TOTAL equivalence failures: {total_fail}")

if __name__ == '__main__':
    main()
