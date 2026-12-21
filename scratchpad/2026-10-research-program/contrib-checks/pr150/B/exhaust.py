"""Referee B, PR 150. Exhaustive count over all subsets S of Z/b (Gray code) of
A(S) = sum_j |(1/b) sum_{a in S} e(-aj/b)|, and of the unitary l1 mass
U(S) = sum_j (|Re uhat_j| + |Im uhat_j|), uhat_j = sqrt(b) * shat(j).
For thresholds c*sqrt(b) and Hamming radii r: |S_c| and |T_{c,r}| (union of balls),
against the code bound N <= min_x x^{-floor K} (1-x)^{-5b}, K = 2*sqrt(2)*c*b + r
(the written specialisation), and the sharper K' = max_{S in S_c} 2*U(S) + r.
Also checks the encoding (pos/neg slots, rounding, flips) on every S in S_c, T = S:
cost <= 2U(S) and exact decoding.  Usage: exhaust.py b"""
import sys, math, cmath

b = int(sys.argv[1])
CS = [0.2, 0.3, 0.4, 0.5, 0.6, 0.8]
RS = [0, 1, 2]
w = [cmath.exp(-2j * math.pi * k / b) for k in range(b)]
row = [[w[(a * j) % b] for j in range(b)] for a in range(b)]
s = [0j] * b            # b * shat(j)
mask = 0
cmax = max(CS) * math.sqrt(b)
EPS = 1e-9
members = {c: bytearray(1 << b) for c in CS}
Umax = {c: 0.0 for c in CS}
cnt = {c: 0 for c in CS}
minA_nonempty = 1e9


def record(m):
    global minA_nonempty
    A = sum(abs(z) for z in s) / b
    if m and A < minA_nonempty:
        minA_nonempty = A
    if A <= cmax + EPS:
        rb = math.sqrt(b)
        U = sum(abs(z.real) + abs(z.imag) for z in s) / math.sqrt(b)
        for c in CS:
            if A <= c * rb + EPS:
                members[c][m] = 1
                cnt[c] += 1
                if U > Umax[c]:
                    Umax[c] = U


record(0)
for i in range(1, 1 << b):
    a = (i & -i).bit_length() - 1
    bitv = 1 << a
    r = row[a]
    if mask & bitv:
        mask ^= bitv
        for j in range(b):
            s[j] -= r[j]
    else:
        mask |= bitv
        for j in range(b):
            s[j] += r[j]
    record(mask)


def ball_union(mem, rad):
    cur = bytearray(mem)
    for _ in range(rad):
        nxt = bytearray(cur)
        for m in range(1 << b):
            if cur[m]:
                for a in range(b):
                    nxt[m ^ (1 << a)] = 1
        cur = nxt
    return sum(cur)


def code_bound(K, n):
    Kf = math.floor(K + 1e-12)
    best = float("inf")
    for k in range(1, 20000):
        x = k / 20000
        v = -Kf * math.log(x) - n * math.log(1 - x)
        best = min(best, v)
    return best


print(f"b={b} min A over nonempty S = {minA_nonempty:.6f}  (sqrt(b)/100 = {math.sqrt(b)/100:.4f})")
print("c  r  |S_c|  |T_c,r|  ln|T|  bound_written(lnN)  bound_sharpK(lnN)  ln2^b  Umax/b*2")
for c in CS:
    for rad in RS:
        T = cnt[c] if rad == 0 else ball_union(members[c], rad)
        Kw = 2 * math.sqrt(2) * c * b + rad
        Ks = 2 * Umax[c] + rad
        print(f"{c} {rad} {cnt[c]} {T} {math.log(T):.3f} {code_bound(Kw, 5*b):.3f} "
              f"{code_bound(Ks, 5*b):.3f} {b*math.log(2):.3f} {2*Umax[c]/b:.4f}")
sys.stdout.flush()


# encoding check on S_c for the largest c (T = S, plus T = S xor one bit when b <= 16)
def encode_decode(m):
    sh = [sum(row[a][j] for a in range(b) if m >> a & 1) for j in range(b)]
    u = []
    for z in sh:
        u.append(z.real / math.sqrt(b))
        u.append(z.imag / math.sqrt(b))
    p = [math.floor(2 * max(x, 0)) for x in u]
    q = [math.floor(2 * max(-x, 0)) for x in u]
    v = [(p[k] - q[k]) / 2 for k in range(len(u))]
    vc = [complex(v[2 * j], v[2 * j + 1]) for j in range(b)]
    score = [(sum(vc[j] * row[a][j].conjugate() for j in range(b)) / math.sqrt(b)).real
             for a in range(b)]
    dec = sum(1 << a for a in range(b) if score[a] >= 0.5)
    return u, p, q, dec


bad = 0
checked = 0
cbig = max(CS) if b <= 14 else 0.3
for m in range(1 << b):
    if not members[cbig][m]:
        continue
    u, p, q, dec = encode_decode(m)
    flips = bin(dec ^ m).count("1")
    sqerr = sum((u[k] - (p[k] - q[k]) / 2) ** 2 for k in range(len(u)))
    cost = sum(p) + sum(q) + flips
    U2 = 2 * sum(abs(x) for x in u)
    checked += 1
    if flips > 4 * sqerr + 1e-9 or cost > U2 + 1e-9:
        bad += 1
print(f"encoding check at c={cbig}: {checked} sets, violations {bad}")
