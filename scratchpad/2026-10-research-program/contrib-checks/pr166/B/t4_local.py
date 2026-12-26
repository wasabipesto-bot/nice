# PR 166 referee B, test T4: the counting of section 2 ("Counting both congruences"), brute force.
# Local claim at a prime p | b: with l = v_p(T), E = v_p(b) + 3l, offsets U, V with j = v_p(V - U),
# the number of x mod p^(E-l) with (Tx+U)^3 = c1 and (Tx+V)^3 = c2 mod p^E is at most 3 p^(2j), every (c1, c2).
# Also the two cases separately (zero target: p^(E - ceil(E/3)); unit-like target of valuation 3w: 3 p^(2w)).
# Global claim (CRT): classes of x mod bT^2 with both cubes fixed mod bT^3 number at most 3^omega (V-U)^2.
# Mutants: bound p^(2j) (no 3), 3 p^(2j-1), and globally 3^omega replaced by 1.
import math, itertools, random

def vp(n, p):
    if n == 0:
        return 10 ** 9
    v = 0
    while n % p == 0:
        n //= p; v += 1
    return v

def local(p, vb, l, unit_T):
    E = vb + 3 * l
    mod = p ** E
    T = p ** l * unit_T
    xm = p ** (E - l)
    worst = 0; fails = 0; mutA = 0; mutB = 0; n = 0
    caseZ = 0; caseU = 0
    rng = range(mod)
    for U in range(min(mod, 60)):
        for dlt in range(1, min(mod * p, 200) + 1):
            V = U + dlt
            j = vp(dlt, p)
            cnt = {}
            for x in range(xm):
                k = (pow(T * x + U, 3, mod), pow(T * x + V, 3, mod))
                cnt[k] = cnt.get(k, 0) + 1
            mx = max(cnt.values())
            n += 1
            if mx > 3 * p ** (2 * j):
                fails += 1
            if mx > p ** (2 * j):
                mutA += 1
            if j >= 1 and mx > 3 * p ** (2 * j - 1):
                mutB += 1
            worst = max(worst, mx / (3 * p ** (2 * j)))
    return n, fails, mutA, mutB, worst

def single_fibres(p, k):
    # fibre sizes of z -> z^3 mod p^k by valuation of the target
    mod = p ** k
    cnt = {}
    for z in range(mod):
        c = pow(z, 3, mod)
        cnt[c] = cnt.get(c, 0) + 1
    bad = 0
    for c, f in cnt.items():
        if c == 0:
            bound = p ** (k - (k + 2) // 3)
            if f != bound:
                bad += 1
        else:
            v = vp(c, p)
            assert v % 3 == 0 and v < k
            w = v // 3
            if f > 3 * p ** (2 * w):
                bad += 1
    return len(cnt), bad, max(cnt.values())

def glob(b, T, Ur, Vr):
    K = b * T ** 3
    xm = b * T * T
    ps = [p for p in range(2, b + 1) if b % p == 0 and all(p % r for r in range(2, p))]
    om = len(ps)
    n = fails = mut = 0
    for U in Ur:
        for V in Vr:
            if V == U:
                continue
            cnt = {}
            for x in range(xm):
                kk = (pow(T * x + U, 3, K), pow(T * x + V, 3, K))
                cnt[kk] = cnt.get(kk, 0) + 1
            mx = max(cnt.values())
            n += 1
            if mx > 3 ** om * (V - U) ** 2:
                fails += 1
            if mx > (V - U) ** 2:
                mut += 1
    return n, fails, mut

print('single cube fibres z^3 = c mod p^k (zero target exactly p^(k-ceil(k/3)); others <= 3 p^(2w)):')
for p in (2, 3, 5, 7, 13):
    for k in range(1, 8):
        if p ** k > 200000:
            break
        nc, bad, mf = single_fibres(p, k)
        print(f'  p={p} k={k}: targets={nc} violations={bad} largest fibre={mf}')
print('local two-offset counts:')
for p in (2, 3, 5, 7, 13):
    for vb in (1, 2):
        for l in (0, 1):
            if p ** (vb + 3 * l) > 3000:
                continue
            for ut in (1, 2 if p != 2 else 3):
                n, f, a, bb, w = local(p, vb, l, ut)
                print(f'  p={p} v_p(b)={vb} l={l} unitT={ut}: cases={n} fails={f} '
                      f'mutant(no 3) fails={a} mutant(3p^(2j-1)) fails={bb} worst/bound={w:.3f}')
print('global CRT counts mod bT^2:')
for b, T in ((6, 1), (6, 2), (6, 3), (10, 1), (12, 1), (12, 2), (30, 1), (6, 6)):
    n, f, m = glob(b, T, range(0, 7), range(0, 25))
    print(f'  b={b} T={T}: cases={n} fails={f} mutant(no 3^omega) fails={m}')
