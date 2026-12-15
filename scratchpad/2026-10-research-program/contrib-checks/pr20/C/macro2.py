"""Referee C, PR 20: a genuine binary macro root (b = 2, L = 7, d = 127, P = 7 d^2, m = 8, V = 5P, x_1 = P,
H_c = 0, no high part). Reads the bulk gaps of n^2 and n^3 digit by digit and compares with (1), (5), (2).
Own code; nothing copied from the contribution."""
import math, sys
from fractions import Fraction as Fr

b, p, q, L = 2, 1, 1, 7
d = (b**L - 1) // p
D2 = d * d
P = L * D2
m = 8
V = 5 * P
x1 = P
MARGIN = 256          # skip this many bits above each formal site (window of the lower site)

# square pair (section 1) for a = 0, 1 at b = 2: r = 1 ("001"), r + 2p = 3 ("011")
def word_int(a, r):
    return sum(a << i for i in range(3, L)) + r
h = {}
for a in (0, 1):
    N = word_int(a, 1)
    h[a] = (N // p) * pow(2, -1, d) % d
words = {}
for a in (0, 1):
    for c, rr in ((h[a], 1), ((h[a] + 1) % d, 3)):
        words[c] = [a] * (L - 3) + [int(ch) for ch in format(rr, "03b")]  # most significant first
print("h_0, h_1 =", h[0], h[1])

# state lists: groups of even length, alternating h_a, h_a + 1, in increasing a
def lst(n0, n1):
    out = []
    for a, k in ((0, n0), (1, n1)):
        out += [h[a] if t % 2 == 0 else (h[a] + 1) % d for t in range(k)]
    assert len(out) == m
    return out
c0 = lst(4, 4)
c1 = lst(2, 6)
cl = [c0, c1]

# coefficients (section 3)
z = [0] * m
acc = 0
for i in range(m):
    acc += c1[i] - c0[i]
    z[i] = acc % d
Dc = [-2 * d + z[i] for i in range(m)]
Cc = [d + ((c0[i] - (z[i - 1] if i >= 1 else 0)) % d) for i in range(m)]
for i in range(m):   # telescoping: state values mod d
    s0 = Cc[i] + (Dc[i - 1] if i >= 1 else 0)
    s1 = Cc[i] + Dc[i]
    assert s0 % d == c0[i] and s1 % d == c1[i], i

B = 1 << V
R = (B - 1) * (1 + B**m)
assert R % d == 0
R //= d
n = R + sum((Cc[i] + Dc[i] * (1 << x1)) * B**i for i in range(m))
assert n > 0
print("bits of n:", n.bit_length(), file=sys.stderr)
n2 = n * n
n3 = n2 * n
s2 = bin(n2)[2:][::-1]
s3 = bin(n3)[2:][::-1]
print("bits of n^2, n^3:", len(s2), len(s3))

def expansion(num, den, length):
    """first `length` digits of num/den (0 <= num < den), most significant first"""
    out = []
    x = num
    for _ in range(length):
        x *= b
        t = x // den
        out.append(t)
        x -= t * den
    return out

def read_gap(s, lo, hi):
    """digits at positions hi-1, hi-2, ..., lo  (top of the gap first)"""
    return [int(s[i]) for i in range(hi - 1, lo - 1, -1)]

def state_of(y):
    return 0 if y < x1 else 1

# --- square: bulk columns -------------------------------------------------------------------
sq_ok = sq_bad = 0
sq_cols = [(0, i) for i in range(2, m)] + [(1, i) for i in range(2, m - 1)]
for beta, i in sq_cols:
    a = beta * m + i
    sites = [0, x1, 2 * x1, V]
    for lo, hi in zip(sites, sites[1:]):
        l = state_of(lo + 1)
        c = cl[l][i]
        g = read_gap(s2, a * V + lo + MARGIN, a * V + hi)
        # predicted: expansion of 2c/d from the top of the gap
        pred_word = words[c]
        pred = [pred_word[t % L] for t in range(len(g))]
        if g == pred:
            sq_ok += 1
        else:
            sq_bad += 1
            k = next(t for t in range(len(g)) if g[t] != pred[t])
            print("square mismatch col", a, "gap", lo, hi, "at depth", k)
print(f"square bulk gaps matching the predicted periodic word exactly: {sq_ok}, mismatches: {sq_bad}")

# --- cube: bulk columns -------------------------------------------------------------------
kp = (1, 2, 1)
cu_ok = cu_bad = 0
units = nonunits = 0
worst_l1 = 0.0
for beta in range(3):
    for i in range(3, m):
        a = beta * m + i
        sites = [0, x1, 2 * x1, 3 * x1, V]
        for lo, hi in zip(sites, sites[1:]):
            l = state_of(lo + 1)
            delta = (cl[l][i - 1] - cl[l][i]) % d
            g = read_gap(s3, a * V + lo + MARGIN, a * V + hi)
            t = 40
            T = int("".join(map(str, g[:t])), 2)
            xi = -(-T * D2 // (1 << t))
            pred = expansion(xi, D2, len(g))
            match = (g == pred)
            congr = (xi - 3 * kp[beta] * delta) % d == 0
            if match and congr:
                cu_ok += 1
            else:
                cu_bad += 1
                print("cube mismatch col", a, "gap", lo, hi, "match", match, "congruence", congr)
            good = delta in (1, d - 1)
            if math.gcd(xi, d) == 1:
                units += 1
            else:
                nonunits += 1
            if hi - lo - MARGIN >= P:
                # law over one full period (from the top)
                cnt = [0, 0]
                for tdig in g[:P]:
                    cnt[tdig] += 1
                l1 = sum(abs(cnt[c] / P - 0.5) for c in range(2))
                if good:
                    worst_l1 = max(worst_l1, l1 * d / b)
print(f"cube bulk gaps: expansion of xi/d^2 matches the whole gap and xi = 3k'(c_(i-1)-c_i) mod d: {cu_ok}, failures: {cu_bad}")
print(f"cube gaps with xi a unit mod d: {units}, not a unit: {nonunits}")
print(f"good-difference long gaps: worst l1 over one period = {worst_l1:.4f} * (b/d)  (claim (2): <= 2)")

# exceptional differences per state (group boundaries)
for l in (0, 1):
    bad = [i for i in range(1, m) if (cl[l][i - 1] - cl[l][i]) % d not in (1, d - 1)]
    print(f"state {l}: indices with difference not +-1: {bad} (claim: at most b-1 = {b - 1})")
