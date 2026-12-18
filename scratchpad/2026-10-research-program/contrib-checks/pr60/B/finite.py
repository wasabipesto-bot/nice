# referee B, PR 60: the finite parts, from my own reading of the mathematics.
# (1) case table: g = gcd(x^2, m) <= 11 for m = 2^i 3^j, i, j >= 3, by valuations (and brute force at small m);
# (2) the finite reduction of §3 from the rectangles of §2.3 and the tests of §3;
# (3) §5: z^3 = s (mod D) => 3z = 3s (mod D) for D = 32, 243; (3sk)^2 (3sk + 5) != 0 mod D;
# (4) the residue orbits of m modulo g*l^4 (the §4 case counts 11, 243, 25 and 6,564).
import math
# (1)
tab = set()
for i in range(3, 9):
    for j in range(3, 7):
        m = 2 ** i * 3 ** j
        for v2 in range(0, 5):
            for v3 in range(0, 4):
                g = 2 ** min(2 * v2, i) * 3 ** min(2 * v3, j)
                d = 2 ** min(3 * v2, i) * 3 ** min(3 * v3, j)
                if g <= 11: tab.add((g, d, v2 if v2 < 2 else '>=2', v3, i == 3))
print("(1) (g, d, v2(x), v3(x), i==3) with g <= 11:", sorted(tab, key=str))
bad = 0
for m in (216, 432, 648, 1296, 1944, 2592):
    for x in range(1, m):
        g = math.gcd(x * x, m)
        if g <= 11 and g not in (1, 4, 8, 9): bad += 1
        if g == 8 and (m % 16 == 0): bad += 1
print("    brute force g <= 11 outside {1,4,8(i=3),9}:", bad)
# (2)
def removed(g, Q, U):
    Us = 900 if g == 1 else 400
    if g == 1 and Q > 248 or g != 1 and Q > 80 or U > Us: return True
    if g == 1 and 16 <= Q: return True
    if g != 1 and 16 <= Q: return True
    if 12 <= U: return True
    if 12 <= Q <= 15: return True
    if g == 1 and 6 <= Q <= 15 and 6 <= U <= 11: return True
    if g in (4, 8, 9) and 6 <= Q <= 15 and 3 <= U <= 11: return True
    if g in (4, 9) and 3 <= Q <= 5 and 6 <= U <= 11: return True
    return False
surv = []
for g, e in ((1, 1), (4, 2), (8, None), (9, 3)):
    for Q in range(1, 249):
        for U in range(1, 901):
            if removed(g, Q, U): continue
            if g == 8:
                if U % 24: continue            # 3 | Q forced, then 24 | t
            else:
                q = e * Q
                if math.gcd(U, 216) != math.gcd(q, 216): continue
                if e in (1, 2) and not (q % 3 == 0 or q % 4 == 0): continue
                if e == 3 and not ((U - 3 * Q) % 27 == 0 or (U + 3 * Q) % 27 == 0): continue
            surv.append((g, Q, U))
print("(2) survivors:", surv)
# (3)
for D in (32, 243):
    ok = all((3 * z - 3 * s) % D == 0 for s in (1, -1) for z in range(D) if (z ** 3 - s) % D == 0)
    nz = all((3 * s * k) ** 2 * (3 * s * k + 5) % D != 0 for s in (1, -1) for k in (1, 2, 3, 4))
    print(f"(3) D={D}: lift ok {ok}; final table nonzero {nz}")
# (4)
tot = 0
for l, g in ((6, 4), (9, 1), (12, 1)):
    mod = g * l ** 4; seen = set(); todo = [216 % mod]
    while todo:
        r = todo.pop()
        if r in seen: continue
        seen.add(r); todo += [2 * r % mod, 3 * r % mod]
    fam = {2 ** i * 3 ** j % mod for i in range(3, 80) for j in range(3, 60)}
    shapes = {6: 2 * 3, 9: 2 * 6, 12: 2 * 6}[l]   # r = +-e, h choices
    print(f"(4) l={l}: modulus {mod}, orbit size {len(seen)}, equals family residues {seen == fam}, cases x2 sides = {len(seen) * shapes * 2}")
    tot += len(seen) * shapes * 2
print("    total cases", tot)
