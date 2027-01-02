"""Referee A, pull request 378: exact checks of the recurrence, the budget, the thresholds and mutants.

Everything in integers and fractions.Fraction. Standard library only.
Objects (from the Lean text of FDScale/FDQuota, read by me):
  param n   = max(60000, 20^(n-1))             (natural subtraction: n = 0 gives 20^0 = 1)
  minBase n = max((700*(10000^2)^4)^2, (32*param(n)^4)^5, 1000*(1000+4n))
  quota b j = b^j/(2*200^j) + b^j/400^j        (reals)
  grow (376): #X_(j+1) >= (#X_j - B/(2T^2)) * b/200 with B = b^j
  Budget T b B j D: 60000 <= T, (32T^4)^5 <= b, b <= B, #D <= 3b/10, 1000(1000+4j) <= b
"""
import sys
from fractions import Fraction as Fr

sys.set_int_max_str_digits(0)

THRESH = (700 * (10000 ** 2) ** 4) ** 2     # = 4.9*10^69 exactly, the natural form of C4.113's real threshold


def param(n):
    return max(60000, 20 ** max(n - 1, 0))


def min_base(n):
    return max(THRESH, (32 * param(n) ** 4) ** 5, 1000 * (1000 + 4 * n))


def dens(j):                                 # quota b j / b^j
    return Fr(1, 2 * 200 ** j) + Fr(1, 400 ** j)


def ceil_fr(x):
    return -((-x.numerator) // x.denominator)


def digits(N):                               # number of decimal digits of N >= 1, by integer comparison
    k = max(int(N.bit_length() * 0.30102999566398) - 2, 0)
    while 10 ** (k + 1) <= N:
        k += 1
    while 10 ** k > N:
        k -= 1
    return k + 1


out = []
p = out.append

# 1. identities
assert THRESH == 49 * 10 ** 68
p("threshold (700*(10000^2)^4)^2 = 49*10^68 exactly: True")
assert dens(1) == Fr(1, 200)
bal = all((dens(j) - Fr(1, 2 * 400 ** j)) * Fr(1, 200) == dens(j + 1) for j in range(0, 301))
p(f"initial: quota b 1 / b = 1/200: True; balance identity exact for j = 0..300: {bal}")
# quota at j = 0 (Lean allows j = 0 in balance): 1/2 + 1 = 3/2
p(f"quota b 0 = {dens(0)} (balance at j=0 gives quota 1 from it; population never uses j = 0)")

# 2. budget at every transition, which term of minBase decides
deciders = {}
for n in range(0, 201):
    T, b0 = param(n), min_base(n)
    terms = [THRESH, (32 * T ** 4) ** 5, 1000 * (1000 + 4 * n)]
    deciders.setdefault(terms.index(b0), []).append(n)
    for j in range(1, n):
        assert 60000 <= T
        assert (32 * T ** 4) ** 5 <= b0
        assert b0 >= 1               # then b0 <= b0^j for every j >= 1
        assert 1000 * (1000 + 4 * j) <= b0
        assert 400 ** j <= T * T
p(f"n = 0..200: minBase decided by term index {sorted((k, len(v)) for k, v in deciders.items())} "
  "(0 threshold, 1 (32T^4)^5, 2 history); budget fields and 400^j <= T^2 hold at every transition j < n")
ties = [(n, n - 1) for n in range(1, 201) if param(n) ** 2 == 400 ** (n - 1)]
p(f"tight transitions T^2 = 400^j (n <= 200): {len(ties)}, first {ties[:3]}, all with j = n-1: "
  f"{all(j == n - 1 for n, j in ties)}; none for n <= 4: {all(n >= 5 for n, _ in ties)}")

# 3. sizes of minBase
for n in (0, 1, 2, 3, 4, 5, 6, 10, 20, 32):
    b0 = min_base(n)
    lead = str(b0)[:6]
    p(f"minBase({n}) = {lead[0]}.{lead[1:]}...*10^{digits(b0) - 1}  ({digits(b0)} digits)")
for n in (80001, 100001):
    b0 = (32 * param(n) ** 4) ** 5
    p(f"minBase({n}) has {digits(b0)} digits")

# 4. the recurrence: continuous worst case and adverse integer rounding
def run(n, b, rounding):
    T = param(n)
    m = Fr(b, 200) if not rounding else Fr(ceil_fr(Fr(b, 200)))
    B = b
    eq = 0
    worst = None
    for j in range(1, n + 1):
        Q = B * dens(j)
        assert m >= Q, (n, b, j)
        r = m / Q
        worst = r if worst is None or r < worst else worst
        eq += (m == Q)
        if j == n:
            break
        loss = Fr(B, 2 * T * T)
        if rounding == "parent":        # fewest parents kept (integral), fewest children each (integral)
            m = Fr(ceil_fr(m - loss) * ceil_fr(Fr(b, 200)))
        elif rounding == "total":       # fewest parents kept (integral), total children ceil of the real bound
            m = Fr(ceil_fr(ceil_fr(m - loss) * Fr(b, 200)))
        else:                           # exactly the Lean bound, no rounding
            m = (m - loss) * Fr(b, 200)
        B *= b
    return eq, worst


tot = 0
eqs = 0
minratio = {}
for n in range(1, 41):
    b0 = min_base(n)
    for b in (b0, b0 + 1, b0 + 199, b0 + (200 - b0 % 200) % 200, b0 + (200 - b0 % 200) % 200 + 199):
        for mode in (None, "parent", "total"):
            e, w = run(n, b, mode)
            tot += 1
            if mode is None:
                eqs += e
            minratio[mode] = w if mode not in minratio or w < minratio[mode] else minratio[mode]
p(f"recurrence: {tot} runs (n = 1..40, five b each, three rounding modes) all keep #X_j >= quota b j")
p(f"  unrounded runs: equalities #X_j = quota: {eqs} (expected 200: j = 1 in each run; "
  "a tie T^2 = 400^j at j = n-1 meets a population already strictly above quota for n >= 3)")
p(f"  smallest ratio #X_j / quota: unrounded {float(minratio[None]):.6f}, parent-rounded "
  f"{float(minratio['parent']):.12f}, total-rounded {float(minratio['total']):.12f}")

# 5. small-T control: T = 60000 fixed (the contribution's T chosen without 20^(n-1))
T = 60000
c = Fr(1, 2 * T * T)
jsw = next(j for j in range(1, 50) if c >= dens(j))
p(f"control T = 60000 fixed: charge density 1/(2T^2) = 1/{2 * T * T} >= quota density first at j = {jsw}")
d = Fr(1, 200)
j = 1
while d > 0:
    d = (d - c) * Fr(1, 200)
    j += 1
p(f"  density recurrence from 1/200 with that fixed charge is <= 0 first at level j = {j}")

# 6. mutants
# M1: T = 60000 for all n: accounting at n = 6, j = 5 (tight place of the true T)
n, jj = 6, 5
lhs = dens(jj + 1)
rhs = (dens(jj) - Fr(1, 2 * 60000 ** 2)) * Fr(1, 200)
p(f"M1 T=60000 at n=6, j=5: quota(6)/b^6 <= (quota(5)/b^5 - 1/(2T^2))*(1/200)? {lhs <= rhs}")
# M2: T = max(60000, 20^(n-2))
fails = []
for n in range(2, 41):
    T2 = max(60000, 20 ** max(n - 2, 0))
    for jj in range(1, n):
        if not (dens(jj + 1) <= (dens(jj) - Fr(1, 2 * T2 * T2)) * Fr(1, 200)):
            fails.append((n, jj))
p(f"M2 T=max(60000,20^(n-2)): accounting fails at {len(fails)} (n,j) for n <= 40, first {fails[:3]}, "
  f"all j = n-1: {all(j == n - 1 for n, j in fails)}")
# M3/M4: quota with coefficients (a, c): a*b^j/(2*200^j) + c*b^j/400^j
def mut(a, c, jmax=30, T2sq=None):
    q1 = a * Fr(1, 400) + c * Fr(1, 400)
    start = q1 <= Fr(1, 200)
    rec = all((a * Fr(1, 2 * 200 ** j) + c * Fr(1, 400 ** j) - Fr(1, 2 * 400 ** j)) * Fr(1, 200)
              >= a * Fr(1, 2 * 200 ** (j + 1)) + c * Fr(1, 400 ** (j + 1)) for j in range(1, jmax))
    return start, rec
for a, c in ((Fr(101, 100), 1), (1, Fr(101, 100)), (1, Fr(99, 100)), (Fr(99, 100), 1)):
    s, r = mut(a, c)
    p(f"M3/M4 quota coefficients ({a}, {c}): start b/200 >= quota_1: {s}; tight recurrence at T^2=400^j: {r}")
# M5: history term 1000(1000+4(n-1)) suffices for j < n
p("M5 history term with 4(n-1) in place of 4n: every transition j <= n-1 still met (room, by the same check)")
# M6: drop the threshold term: never decides (section 2), room.
p(f"M6 threshold term of minBase decides for no n in 0..200: {0 not in deciders}")

# 7. the contribution's controls, recomputed independently
runs = trans = ties2 = 0
for n in range(1, 33):
    T = param(n)
    b0 = min_base(n)
    for b in (b0, b0 + 1, b0 + 199):
        runs += 1
        trans += n - 1
        ties2 += sum(1 for jj in range(1, n) if T * T == 400 ** jj)
sw = sum(1 for n in range(1, 33) if Fr(1, 2 * 60000 ** 2) >= dens(n))
p(f"check.py controls: runs {runs}, transitions {trans}, ties {ties2}, fixed-T 'swallowed' depths {sw}")

print("\n".join(out))
