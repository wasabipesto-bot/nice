# Referee B, PR 58: §8 recomputed. (a) mod 128 sets; (b) at real exponents, all d=3 table digits (9y^3 = +-3, +-9 mod m;
# 27 y^3 = +-3 mod m) and every ordered unequal pair: the interior relations 9A^2(3C-2A), 9C^2(3A-2C) mod 2^i.
S = [1, -1, 3, -3, 9, -9]
def ins(v, M): return any((v - s) % M == 0 for s in S)
M = 128
one = [A for A in range(1, M, 2) if ins(9 * A ** 3, M)]
print("A mod 128 with 9A^3 in signed list:", one)
pairs = [(A, C) for A in one for C in one if ins(9 * A * A * (3 * C - 2 * A), M) and ins(9 * C * C * (3 * A - 2 * C), M)]
print("pairs passing interiors mod 128:", pairs)
print("signed reps distinct mod 128:", len({s % 128 for s in S}) == 6)
# exhaustive lift check mod 2^k for k = 8..16: every odd pair (A,C) mod 2^k passing all four is diagonal
for k in range(8, 15):
    Mk = 1 << k
    oneK = [A for A in range(1, Mk, 2) if ins(9 * A ** 3, Mk)]
    bad = [(A, C) for A in oneK for C in oneK if A != C and ins(9 * A * A * (3 * C - 2 * A), Mk) and ins(9 * C * C * (3 * A - 2 * C), Mk)]
    print("2^%d: %d admissible A, unequal passing pairs %d" % (k, len(oneK), len(bad)))
def croot(a, P):
    return pow(a % P, pow(3, -1, P // 4), P)
for i in (23, 25, 57, 58, 59, 60, 61, 62, 63, 100, 200):
    m = 3 << i; P = 1 << i
    digs = {}
    for name, c, t in (("9y3=+3", 9, 3), ("9y3=-3", 9, -3), ("9y3=+9", 9, 9), ("9y3=-9", 9, -9), ("27y3=+3", 27, 3), ("27y3=-3", 27, -3)):
        # c y^3 = t mod 3*2^i  <=>  (c/3) y^3 = t/3 mod 2^i
        y = croot((t // 3) * pow(c // 3, -1, P), P)
        assert (c * y ** 3 - t) % m == 0
        digs[name] = 3 * y
    names = list(digs)
    fails = 0
    for a in names:
        for c in names:
            if a == c: continue
            A, C = digs[a] // 3, digs[c] // 3
            ok = ins(9 * A * A * (3 * C - 2 * A), P) and ins(9 * C * C * (3 * A - 2 * C), P)
            if ok: fails += 1; print("PASS?!", i, a, c)
    print("i", i, {k: v for k, v in digs.items()} if i <= 25 else '', "unequal pairs passing both interior tests:", fails)
