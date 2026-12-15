# §6 residue table, recomputed from the statement: modulo 512.
M = 512
inv = lambda q: pow(q, -1, M)
def tq(ts, qs): return {(s * t * inv(q)) % M for t in ts for q in qs for s in (1, -1)}
S = tq((3, 9), (1, 3, 7)); S5 = tq((3, 9), (5,)); I = S | S5
Sfull = tq((3, 9), (1, 3, 5, 7))
print("|S|", len(S), "|I|", len(I))
for name, endset in (("S (q=1,3,7)", S), ("S13 (q=1,3 only, after §4)", tq((3, 9), (1, 3))), ("I (q=1,3,5,7)", I)):
    ends = [A for A in range(1, M, 2) if (3 * A ** 3) % M in endset]
    pairs = [(A, C) for A in ends for C in ends
             if (3 * A * A * (3 * C - 2 * A)) % M in I and (3 * C * C * (3 * A - 2 * C)) % M in I]
    offd = [(A, C) for A, C in pairs if A != C]
    print(name, "end residues:", len(ends), ends)
    print("   pairs passing interior:", len(pairs), "off-diagonal:", offd)
    bad = [(A, k) for A in ends for k in (1, 2, 3, 4) if ((3 * A * k) ** 2 * (3 * A * k + 5)) % M == 0]
    print("   digit-sum survivors (A,k) on the diagonal:", bad)
    if offd:
        # for off-diagonal pairs the digit sum gives 5n = 3(uA + vC)·... depends on u,v: note only
        pass
# also: which odd A mod 512 would pass the digit-sum test for some k
print("A passing digit-sum for some k:", [(A, k) for A in range(1, M, 2) for k in (1, 2, 3, 4) if ((3 * A * k) ** 2 * (3 * A * k + 5)) % M == 0])
# x = m-3 : A = 3*2^i - 1 = -1 mod 512 for i >= 9
print("A = -1 in end set S:", (3 * (-1) ** 3) % M in S)
# k = 5L - m over i: 
for i in range(56, 66):
    m = 9 << i; L = -(-(m + 1) // 5); print(i, "k =", 5 * L - m, end="; ")
print()
