# Referee B, PR 48: my own §4 table, residue set S mod 243, and §5 local test.
from fractions import Fraction as Fr
import math

def f(x):  # minorant transform, |x| <= 2
    x = abs(x)
    return (2 - x + math.sin(math.pi * x) / math.pi) / 4 if x <= 2 else 0.0

m19 = 3 ** 19
print("== §4 table: retain (G,q,|t|) iff sum_{1<=i<2G/q} min(1,(7.18G/(27 i t))^2)*(2f(iq/G)+2/m) >= .3")
retained = []
for G in (1, 3, 9):
    for q in range(1, 2 * G):
        if q % 3 == 0:
            continue
        for t in range(1, 15):
            if t % 3 == 0 or math.gcd(q, t) != 1:
                continue
            s = 0.0
            i = 1
            while i * q < 2 * G:
                s += min(1.0, (7.18 * G / (27 * i * t)) ** 2) * (2 * f(i * q / G) + 2 / m19)
                i += 1
            if s >= 0.3:
                retained.append((G, q, t, s))
            elif s >= 0.25:
                print("  near miss (excluded)", G, q, t, round(s, 5))
for r in retained:
    print("  retained", r[:3], "sum=%.5f" % r[3])
# sanity of |t| <= 14 step: .45 + 1.65 (7.18/45)^2 + 1e-6
print("  |t|<=14 step:", 0.45 + 1.65 * (7.18 / 45) ** 2 + 1e-6, " sum i^-2 to 53:", sum(1 / i ** 2 for i in range(1, 54)))

S = set()
for (G, q, t, _) in retained:
    qi = pow(q, -1, 243)
    for sg in (1, -1):
        S.add((sg * t * qi) % 243)
Sc = sorted(min(x, 243 - x) for x in S)
print("== S = ±", sorted(set(Sc)), " size", len(S))
theirs = {1, 2, 4, 5, 35, 49, 61, 73, 91, 97, 98, 104, 119, 121}
theirS = {x % 243 for y in theirs for x in (y, -y)}
print("   equals contribution's S:", S == theirS)

def local(Sset, label):
    roots = [A for A in range(81) if A % 3 and (A ** 3) % 243 in Sset]
    # check A^3 mod 243 depends on A mod 81 only
    pairs = [(A, C) for A in roots for C in roots if (A - C) % 3 == 0 and (A - C) % 9 != 0]
    p7 = [(A, C) for (A, C) in pairs if ((3 * C - 2 * A) * A * A) % 243 in Sset]
    p71 = [(A, C) for (A, C) in p7 if ((3 * A - 2 * C) * C * C) % 243 in Sset]
    p1 = [(A, C) for (A, C) in pairs if ((3 * A - 2 * C) * C * C) % 243 in Sset]
    print(f"== local test [{label}]: roots mod 81 {roots}; ordered pairs {len(pairs)}; after Z7: {len(p7)} {p7}; after Z1 too: {len(p71)}; Z1 alone: {len(p1)}")
    return p71

# independence of lifts: check over A, C mod 243 (i.e. all lifts of residues mod 81) directly
def full243(Sset):
    bad = []
    for A in range(243):
        if A % 3 == 0 or (A ** 3) % 243 not in Sset: continue
        for C in range(243):
            if C % 3 == 0 or (C ** 3) % 243 not in Sset: continue
            if (A - C) % 3 or (A - C) % 9 == 0: continue
            if ((3*C-2*A)*A*A) % 243 in Sset and ((3*A-2*C)*C*C) % 243 in Sset:
                bad.append((A, C))
    return bad

local(S, "my S")
print("   direct over A,C mod 243 (no reduction):", full243(S))
# robustness: which single elements of S are essential? add each residue prime to 3 to S and see if a pair survives
crit = []
for x in range(243):
    if x % 3 == 0 or x in S: continue
    S2 = S | {x, (-x) % 243}
    if full243(S2): crit.append(min(x, 243 - x))
print("== residues whose addition (±) to S would break the local test:", sorted(set(crit)))
# also check whether dropping A≢C mod 9 matters
roots = [A for A in range(243) if A % 3 and (A ** 3) % 243 in S]
ok9 = [(A, C) for A in roots for C in roots if A != C and (A - C) % 9 == 0 and ((3*C-2*A)*A*A) % 243 in S and ((3*A-2*C)*C*C) % 243 in S]
print("   pairs with A≡C mod 9 passing both (shows the mod-9 input is needed):", len(ok9))
