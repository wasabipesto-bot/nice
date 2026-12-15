# Referee B, PR 20: real-integer test of the bulk formula (5) with the repunit denominator, together with
# the square-word lemma (1): build n = R + S0 (no high part) and read digit windows of n^2 and n^3.
# Usage: root.py b L m seed
import sys, random

b, L, m, seed = (int(x) for x in sys.argv[1:5])
random.seed(seed)
p = b - 1
d = (b ** L - 1) // p
assert b ** L == 1 + p * d
q = p
V = L * d * d                      # multiple of L d^2 (reduces d^-3 terms)
step = L * d                       # offsets multiples of L d (reduces d^-2 terms)
fr = [0.2 + 0.075 * (j - 1) / max(q - 1, 1) for j in range(1, q + 1)] if q > 1 else [0.2]
x = [0] + [step * max(1, round(f * V / step)) for f in fr]
for j in range(1, q):
    if x[j + 1] <= x[j]:
        x[j + 1] = x[j] + step
assert x[q] < 2 * x[1] and 3 * x[q] < V, (x, V)

# square words and h_a
inv2 = pow(2, -1, d)
word = {}
hval = {}
for a in range(b):
    hi = a * (b ** L - b ** 3) // p
    r = [r for r in range(p, 2 * p) if (hi + r) % p == 0][0]
    N = hi + r
    h = (N // p) * inv2 % d
    hval[a] = h
    word[(a, 0)] = N
    word[(a, 1)] = N + 2 * p

def wdigits(v):
    ds = []
    for _ in range(L):
        ds.append(v % b); v //= b
    return ds[::-1]

# strings: for each state l and index i a digit a and a choice e in {0,1}; c = h_a + e (mod d)
asg = [[None] * m for _ in range(q + 1)]
cval = [[None] * m for _ in range(q + 1)]
for l in range(q + 1):
    for i in range(m):
        while True:
            a = random.randrange(b); e = random.randrange(2)
            c = (hval[a] + e) % d
            if i == 0 or c != cval[l][i - 1]:
                break
        asg[l][i] = (a, e); cval[l][i] = c

z = {}
for j in range(1, q + 1):
    acc = 0
    for i in range(m):
        acc += cval[j][i] - cval[j - 1][i]
        z[(i, j)] = acc % d
for j in range(1, q + 1):
    z[(-1, j)] = 0
D = {(i, j): -2 * d + z[(i, j)] for i in range(m) for j in range(1, q + 1)}
C = [d + (cval[0][i] - sum(z[(i - 1, j)] for j in range(1, q + 1))) % d for i in range(m)]

B = b ** V
R = (B - 1) * (1 + B ** m)
assert R % d == 0
R //= d
S0 = 0
for i in range(m - 1, -1, -1):
    s = C[i] + sum(D[(i, j)] * b ** x[j] for j in range(1, q + 1))
    S0 = S0 * B + s
n = R + S0
assert n > 0
n2 = n * n
n3 = n2 * n
print("built: b", b, "L", L, "d", d, "V", V, "x", x[1:], "bits n3", n3.bit_length()); sys.stdout.flush()

# digit extraction
def to_digits(N, base):
    """least significant first."""
    if base & (base - 1) == 0:
        k = base.bit_length() - 1
        s = bin(N)[2:]
        pad = (-len(s)) % k
        s = "0" * pad + s
        return [int(s[t:t + k], 2) for t in range(len(s) - k, -1, -k)]
    # recursive splitting, powers base^(2^t * c0)
    c0 = 64
    pows = [base ** c0]
    while pows[-1].bit_length() * 2 <= N.bit_length() + 64:
        pows.append(pows[-1] * pows[-1])
    out = []
    def rec(v, t, full):
        if t < 0:
            ds = []
            for _ in range(c0):
                ds.append(v % base); v //= base
            out.extend(ds)
            return
        hi, lo = divmod(v, pows[t])
        rec(lo, t - 1, True)
        rec(hi, t - 1, full)
    rec(N, len(pows) - 1, False)
    while len(out) > 1 and out[-1] == 0:
        out.pop()
    return out

dg2 = to_digits(n2, b)
dg3 = to_digits(n3, b)
print("digits:", len(dg2), len(dg3)); sys.stdout.flush()
assert sum(dg2[t] * b ** t for t in range(min(50, len(dg2)))) == n2 % b ** min(50, len(dg2))

def sums_upto(r):
    res = {0}
    cur = {0}
    for _ in range(r):
        cur = {s + x[j] for s in cur for j in range(1, q + 1)}
        res |= cur
    return sorted(res)

margin = 300
Ksq = 3 * L
Kcu = 1
while b ** Kcu <= d * d * 10 ** 6:
    Kcu += 1

# square bulk
sq_ok = sq_bad = 0
fs = sums_upto(2) + [V]
for beta, irange in ((0, range(2, m)), (1, range(2, m - 1))):
    for i in irange:
        a_col = beta * m + i
        for f, f2 in zip(fs, fs[1:]):
            if f2 - f < 2 * margin + Ksq:
                continue
            mid = (f + f2) // 2
            l = sum(1 for j in range(1, q + 1) if x[j] < mid)
            top = a_col * V + mid + Ksq // 2
            win = [dg2[t] for t in range(top, top - Ksq, -1)]
            a, e = asg[l][i]
            wd = wdigits(word[(a, 1 - e)]) * (Ksq // L + 2)
            s = "".join(map(chr, [48 + v for v in wd]))
            w = "".join(map(chr, [48 + v for v in win]))
            if w in s:
                sq_ok += 1
            else:
                sq_bad += 1
                if sq_bad < 5:
                    print("square mismatch", beta, i, l, (a, e), win[:12])
print("square bulk windows: ok", sq_ok, "bad", sq_bad)

# cube bulk
cu_ok = cu_bad = 0
fs = sums_upto(3) + [V]
kp = (2, 2, 2)
for beta in range(3):
    for i in range(3, m):
        a_col = beta * m + i
        for f, f2 in zip(fs, fs[1:]):
            if f2 - f < 2 * margin + Kcu:
                continue
            mid = (f + f2) // 2
            l = sum(1 for j in range(1, q + 1) if x[j] < mid)
            top = a_col * V + mid + Kcu // 2
            W = 0
            for t in range(top, top - Kcu, -1):
                W = W * b + dg3[t]
            dd = d * d
            xi = -(-W * dd // b ** Kcu)
            ok = (xi * b ** Kcu // dd == W) and 0 <= xi < dd
            delta = (cval[l][i - 1] - cval[l][i]) % d
            pred = 3 * kp[beta] * delta % d
            g = pow(b, (-1 - top) % L, d)
            if ok and xi % d == g * pred % d:
                cu_ok += 1
            else:
                cu_bad += 1
                if cu_bad < 5:
                    print("cube mismatch", beta, i, l, xi % d, g * pred % d, ok)
print("cube bulk windows: ok", cu_ok, "bad", cu_bad)
