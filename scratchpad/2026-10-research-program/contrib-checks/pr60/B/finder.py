# referee B, PR 60: exact square-cube collision finder for single digits at large m (any size; Python integers).
# For a digit x and an end (low / high), scan cube positions k outward from the start of the cube window and, for each,
# test in O(1) whether D(k) equals a square digit at a position of the window. A hit proves that end < E = ceil(.0888 m).
# Windows (conservative, as XII15 Lemma B): high: square digits j in [2, E-3], cube k in [2, E-5];
# low: square positions p in [2, E-1], cube k in [-E, -1].
import math
def setup(m, x):
    b = m + 1; X = x ** 3; q2, s = divmod(x * x, m); g = math.gcd(s, m); M = m // g
    inv = pow(s // g, -1, M) if M > 1 else 0
    return dict(m=m, b=b, X=X, q2=q2, s=s, g=g, M=M, inv=inv, m3=m ** 3, E=-(-888 * m // 10000))
def cube(S, k):
    m, X = S['m'], S['X']
    Z = (X * (k * (k - 1) // 2) * m * m + X * k * m + X) % S['m3']
    return S['b'] * Z // S['m3']
def sq_high(S, j):
    N = (S['q2'] + (j - 1) * S['s']) % S['m']; return N + (N + S['s'] >= S['m'])
def sq_low(S, p):
    N = ((p + 1) * S['s'] - S['q2'] - 1) % S['m']; return N + (N >= S['s'])
def solve(S, rhs, lo, hi):
    # least c in [lo, hi] with c*s = rhs (mod m), or None
    g, M = S['g'], S['M']
    if rhs % g: return None
    c0 = (rhs // g) * S['inv'] % M if M > 1 else 0
    c = c0 + ((lo - c0 + M - 1) // M) * M if c0 < lo else c0 - ((c0 - lo) // M) * M
    return c if c <= hi else None
def hit_high(S, y):
    m, s, E = S['m'], S['s'], S['E']
    for N in (y, y - 1):
        if N < 0 or N >= m: continue
        if (N == y and y + s < m) or (N == y - 1 and N + s >= m):
            c = solve(S, (N - S['q2']) % m, 1, E - 4)      # c = j - 1, j in [2, E-3]
            if c is not None: return c + 1
    return None
def hit_low(S, y):
    m, s, E = S['m'], S['s'], S['E']
    for N in (y, y - 1):
        if N < 0 or N >= m: continue
        if (N == y and y < s) or (N == y - 1 and N >= s):
            c = solve(S, (N + S['q2'] + 1) % m, 3, E)       # c = p + 1, p in [2, E-1]
            if c is not None: return c - 1
    return None
def first_collision(m, x, side, cap):
    """returns (k, p) of the first cube position (outward from the window start) whose digit equals a window square
    digit, scanning at most cap positions; or None."""
    S = setup(m, x)
    for t in range(cap):
        if side == 'high':
            k = 2 + t
            if k > S['E'] - 5: return None
            y = cube(S, k); p = hit_high(S, y)
            if p is not None:
                assert sq_high(S, p) == y
                return (k, p)
        else:
            k = -1 - t
            if k < -S['E']: return None
            y = cube(S, k); p = hit_low(S, y)
            if p is not None:
                assert sq_low(S, p) == y
                return (k, p)
    return None
