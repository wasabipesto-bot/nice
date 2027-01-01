# Referee B, pull request 338: own exact check of the passage lowerCount -> prefixCount, with mutants.
# Written from the recorded definitions (Product.lean row/prefixCount, Join.lean leftWord/low,
# LiftsGrid.lean win/word/start, UTEvent event, UTLetters written, EPCarry letter, NVGrid sample),
# not from the contributed script.  Exact arithmetic only (int, Fraction).
import sys, random
from fractions import Fraction as F
from math import ceil, floor

SIZE_LIMIT = 40000          # largest B = b^s handled here

def nat_digits(b, n):       # Lean Nat.digits: least significant first, [] for 0
    out = []
    while n:
        n, r = divmod(n, b); out.append(r)
    return out

def left_word(b, x, s):     # Lumen.Full.leftWord
    w = []
    for k in (2, 3):
        w += list(reversed(nat_digits(b, (x * b**s)**k)))[:s]
    return w

def low_digits(b, n, s):    # Niceness.lowDigits (zeros kept)
    return [n // b**i % b for i in range(s)]

def low(b, y, s): return low_digits(b, y*y, s) + low_digits(b, y**3, s)
def win(b, Q, s, eta, h):
    A = (Q**s*eta)**3 // b**(2*s)
    return low_digits(b, A + Q**s*(3*eta*eta)*h, s)

def letter(b, k, u):        # Lumen.Endpoint.letter, u a Fraction
    return floor(F(b)**(k+1)*u) - b*floor(F(b)**k*u)

def written(b, i, t):       # Lumen.UniformTransfer.written, as a list indexed by j < 2i
    return [letter(b, i-1-j//2, t**2 if j % 2 == 0 else t**3) for j in range(2*i)]

def event(b, i, Z, t):
    w = written(b, i, t)
    return len(set(w)) == len(w) and all(a in Z for a in w)

def row(p, b, s, h, r, E, W, x, M=None):
    M = p**(2*s)
    if not (x >= p**s*h and (x - p**s*h) % M == 0): return False
    B = b**s
    if not (B <= 2*x and x < B): return False
    m = b - 1
    if (x - r) % m if m else x != r: return False
    lw = left_word(b, x, s)
    return len(set(lw)) == len(lw) and not (set(lw) & E) and not (set(lw) & W)

def crt(p, b, s, h, r, step_pow=2, residue=True):
    """least a in [0, D) with a = p^s h mod p^(step_pow*s) and (if residue) a = r mod b-1, by search"""
    Mm = p**(step_pow*s); m = b - 1
    D = (m if residue else 1) * Mm
    a0 = (p**s*h) % Mm
    for k in range(m if residue else 1):     # walk the class mod Mm inside [0, D)
        a = a0 + Mm*k
        if not residue or (a - r) % m == 0:
            return a, D
    return None, D

def wide(N, xi, right_closed=False):
    lo = ceil(N/2 - xi)
    hi = floor(F(199, 200)*N - xi) + 1 if right_closed else ceil(F(199, 200)*N - xi)
    return range(lo, hi)

def case(p, Q, stats, rng, mut=None):
    b = p*Q; s = b // 10; B = b**s
    assert b == 10*s and s > 0 and B <= SIZE_LIMIT
    M = p**(2*s); D0 = (b-1)*M; N = F(B, D0)
    lw_cache = {}
    hs = list(range(p**s)); etas = list(range(p**s))
    if len(hs) > 12:
        hs = sorted(set([0, 1, len(hs)-1] + rng.sample(hs, 9)))
        etas = sorted(set([0, 1, len(etas)-1] + rng.sample(etas, 9)))
    for h in hs:
        for eta in etas:
            y = Q**s*eta
            r = (-y) % (b-1)
            assert (r + y) % (b-1) == 0
            E = set(low(b, y, s)); W = set(win(b, Q, s, eta, h))
            Z = set(range(b)) - (E | W)
            stats['cases'] += 1
            stats['Zmin'] = min(stats.get('Zmin', 10**9), len(Z) - 7*s)
            if len(Z) == 7*s: stats['Z_exactly_7s'] += 1
            if E & W: stats['overlap'] += 1
            # direct rows
            direct = [x for x in range(p**s*h, B, M) if row(p, b, s, h, r, E, W, x)]
            direct_wide = [x for x in direct if 200*x < 199*B]
            # sampled side
            if mut == 'step_ps':
                a, D = crt(p, b, s, h, r, step_pow=1)
            elif mut == 'no_residue':
                a, D = crt(p, b, s, h, r, residue=False)
            else:
                a, D = crt(p, b, s, h, r)
            xi = F(a, D); Nn = F(B, D)
            assert 0 <= xi < 1
            if (ceil(F(199, 200)*Nn - xi) + xi)/Nn == F(199, 200): stats['first_excluded_is_199/200'] += 1
            lifted = []
            for j in wide(Nn, xi, right_closed=(mut == 'right_closed')):
                t = (j + xi)/Nn
                assert F(1, 2) <= t and (t <= F(199, 200) if mut == 'right_closed' else t < F(199, 200))
                if t == F(1, 2): stats['left_edge_hit'] += 1
                if t == F(199, 200): stats['right_edge_hit'] += 1
                if j < 0: stats['negative_j'] += 1
                jj = abs(j) if mut == 'abs' else max(j, 0)
                x = a + D*jj
                if mut is None: assert B*t == x, (p, Q, h, eta, j)
                stats['points'] += 1
                if event(b, s, Z, t):
                    lifted.append(x)
            stats['good'] += len(lifted)
            if h: stats['good_nonzero_h'] += len(lifted)
            if len(set(lifted)) != len(lifted): stats['lost_by_collision'] += 1
            bad = [x for x in lifted if not row(p, b, s, h, r, E, W, x)]
            stats['row_failures'] += len(bad)
            if mut is None:
                assert sorted(lifted) == direct_wide, (p, Q, h, eta)
                stats['direct_rows_outside_wide'] += len(direct) - len(direct_wide)

def main():
    pairs = [(p, (10*s)//p) for s in (1, 2, 3) for p in range(1, 10*s+1) if (10*s) % p == 0]
    muts = [None, 'right_closed', 'abs', 'step_ps', 'no_residue']
    for mut in muts:
        stats = {k: 0 for k in ['cases', 'points', 'good', 'good_nonzero_h', 'row_failures', 'lost_by_collision',
                                'negative_j', 'left_edge_hit', 'right_edge_hit', 'overlap', 'Z_exactly_7s',
                                'direct_rows_outside_wide', 'first_excluded_is_199/200']}
        rng = random.Random(338)
        for p, Q in pairs:
            case(p, Q, stats, rng, mut)
        print('mutant' if mut else 'unmutated', mut or '', stats)
    print('pairs', pairs)

if __name__ == '__main__':
    main()
