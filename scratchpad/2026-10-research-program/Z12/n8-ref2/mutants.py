# N8-REFEREE-2: mutants of the hypotheses of Lemmas N8.2-N8.3 (own program, exact).
# M1  orthogonality of N8.3: E_unif |P_u(z)|^2 = 1/n! needs H = 2^n not dividing u(b^a - b^a') for a != a' < n,
#     i.e. v2(b)*min(a,a') < n for all pairs: true iff v2(b) = 1 (or n small). Exact value for several b.
# M2  survival count of N8.2(d): Pr_a[ l^beta | a(2u + 3v'a) ] <= 2 l^(-ceil(beta/2)) for (u,v') not both = 0 mod l.
#     Exact maximum over (u,v') mod l^beta, a mod l^beta, for l = 3 (the mutant), 5, 7, 11.
# M3  multiplicity above 2: tokens concentrated in one class mod H make D_n - D_(n-1) of order 4^n, not kappa.
# M4  the guard: the residue constant R = H*maxclass/(F-2n+1) as a function of F/b (F = size mu - 2j).
from fractions import Fraction as Fr
from itertools import permutations, product
import math

def M1():
    print("M1: E_unif|P_u|^2 * n!  (must be 1 for the orthogonality step), u = 1")
    for b in (10, 14, 22, 12, 20, 8, 16, 6, 18):
        row = []
        for n in (2, 3, 4, 5):
            H = 2 ** n
            perms = list(permutations(range(n)))
            s = 0
            for sg in perms:
                for tu in perms:
                    if all((b ** sg[r] - b ** tu[r]) % H == 0 for r in range(n)):
                        s += 1
            row.append(f"n={n}:{Fr(s, len(perms))}")
        v2 = (b & -b).bit_length() - 1
        print(f"  b={b:2d} (v2(b)={v2}): " + "  ".join(row))

def M2():
    print("M2: max over modes of Pr_a[l^beta | a(2u+3v'a)] / (2 l^-ceil(beta/2))  (<= 1 needed)")
    for l in (3, 5, 7, 11):
        out = []
        for beta in (1, 2, 3, 4):
            if l ** beta > 130:
                break
            Q = l ** beta
            worst = Fr(0)
            for u in range(Q):
                for v in range(Q):
                    if u % l == 0 and v % l == 0:
                        continue
                    c = sum(1 for a in range(Q) if (a * (2 * u + 3 * v * a)) % Q == 0)
                    worst = max(worst, Fr(c, Q))
            bound = Fr(2, l ** ((beta + 1) // 2))
            out.append(f"beta={beta}: max Pr={worst} ratio={float(worst / bound):.3f}")
        print(f"  l={l}: " + "; ".join(out))

def Dn_minus(mu, b, n):
    H = 2 ** n
    toks = [c for c, k in mu.items() for _ in range(k)]
    cnt = {}
    tot = 0
    for tup in permutations(range(len(toks)), 2 * n):
        X = sum(toks[tup[r]] * b ** r for r in range(n))
        Y = sum(toks[tup[n + r]] * b ** r for r in range(n))
        cnt[(X % H, Y % H)] = cnt.get((X % H, Y % H), 0) + 1
        tot += 1
    H2 = H // 2
    low = {}
    for (X, Y), c in cnt.items():
        low[(X % H2, Y % H2)] = low.get((X % H2, Y % H2), 0) + c
    worst = 0
    for X in range(H):
        for Y in range(H):
            dn = Fr(4 ** n * cnt.get((X, Y), 0), tot)
            dn1 = Fr(4 ** (n - 1) * low.get((X % H2, Y % H2), 0), tot)
            worst = max(worst, abs(dn - dn1))
    return worst

def M3():
    print("M3: max_c |D_n - D_(n-1)| for n = 2 at b = 22 (H = 4): spread tokens vs tokens in one class mod 4")
    b = 22
    spread = {c: 1 for c in range(1, 9)}             # 8 labels, D = 1
    spread[2] = 2; spread[5] = 2                      # D = 4
    conc = {0: 3, 4: 3, 8: 3, 12: 1}                  # multiplicity 3, all labels = 0 mod 4 (D = 216)
    conc2 = {0: 2, 4: 2, 8: 1, 12: 1, 16: 1, 20: 1, 1: 1, 3: 1}  # D = 4 but concentrated (not from a target of size b)
    for name, mu in (("spread, D=4", spread), ("multiplicity 3, one class", conc), ("D=4, 6 of 10 tokens in one class", conc2)):
        w = Dn_minus(mu, b, 2)
        toks = sum(mu.values())
        print(f"  {name}: size {toks}, max |D_2 - D_1| = {float(w):.4f}  (4^n = 16; kappa bound with R=3: {16*math.sqrt(9/2):.2f})")

def M4():
    print("M4: residue constant R = H*(b/H+3)/(F-2n+1) at b = 2^8192 (log2 H = n = 4096), as F/b varies")
    for frac in (Fr(1, 2), Fr(2, 5), Fr(1, 3), Fr(1, 4)):
        # H*(b/H+3)/(F-2n+1) ~ b/F for H << b
        print(f"  F >= {frac} b: R -> {float(1/frac):.3f} (+o(1));  8g <= b gives F >= b/2")
    print("  F = b - 2g - 2j >= b - 4g: R <= 3 needs g <= b/6 (1 - o(1)); 1/p_i <= 4^i needs F >= b/2, i.e. 8g <= b")

if __name__ == "__main__":
    M1()
    M2()
    M3()
    M4()
