"""Referee B, pull request 378: exact checks of the fixed-depth recurrence, budgets, sizes, mutants.
Own code, standard library only. Every decision in exact integers or Fractions."""
from fractions import Fraction as Fr
from math import log10, ceil, floor
import sys

sys.set_int_max_str_digits(0)

THRESH = (700 * (10000 ** 2) ** 4) ** 2          # natural form used in minBase
assert THRESH == 49 * 10 ** 68                    # = 4.9e69 = Lean's real `threshold`


def param(n, shift=1):
    e = n - shift
    return max(60000, 20 ** e if e >= 0 else 1)   # Lean: natural subtraction, 20^(0-1) = 20^0 = 1


def min_base(n, shift=1, hist=True, thr=True):
    parts = [(32 * param(n, shift) ** 4) ** 5]
    if thr:
        parts.append(THRESH)
    if hist:
        parts.append(1000 * (1000 + 4 * n))
    return max(parts)


def quota(b, j, c1=Fr(1, 2), r1=200, r2=400):
    return c1 * Fr(b) ** j / r1 ** j + Fr(b) ** j / r2 ** j


def budget(T, b, B, j, D):
    return {"param": 60000 <= T, "growth": (32 * T ** 4) ** 5 <= b, "scale": b <= B,
            "mask": Fr(D) <= Fr(3, 10) * b, "history": 1000 * (1000 + 4 * j) <= b}


def step(m, b, j, T, lossfac=Fr(1, 2)):
    """376 grow: (#X - B/(2T^2)) * (b/200) with B = b^j."""
    return (m - lossfac * Fr(b ** j, T * T)) * Fr(b, 200)


out = []
p = out.append

# A. the identity `balance` (density form) and `initial`
for j in range(1, 121):
    d = lambda k: Fr(1, 2 * 200 ** k) + Fr(1, 400 ** k)
    assert (d(j) - Fr(1, 2 * 400 ** j)) / 200 == d(j + 1)
for b in (1, 7, 199, 200, 201, 10 ** 6 + 3):
    assert quota(b, 1) == Fr(b, 200)
    for j in range(1, 30):
        assert (quota(b, j) - Fr(b) ** j / (2 * 400 ** j)) * Fr(b, 200) == quota(b, j + 1)
p("A balance: identity exact for j=1..120 (density) and for b in {1,7,199,200,201,10^6+3}, j<30; initial exact")

# B. budgets at every transition and the recurrence at the worst real case, n = 1..40
trans = ties = int_ok = 0
for n in range(1, 41):
    T = param(n)
    b0 = min_base(n)
    assert b0 >= THRESH and b0 >= 10000
    for b in (b0, b0 + 1, b0 + 7, b0 + 199):
        Dmax = (3 * b) // 10                      # largest integer #D allowed
        assert Fr(Dmax) <= Fr(3, 10) * b < Fr(Dmax + 1)
        m_real = quota(b, 1)                      # start_count's bound, exactly quota(1)
        m_int = ceil(Fr(b, 200))
        for j in range(1, n):
            bu = budget(T, b, b ** j, j, Dmax)
            assert all(bu.values()), (n, b, j, bu)
            assert 400 ** j <= T * T
            ties += (400 ** j == T * T)
            nxt = step(quota(b, j), b, j, T)      # worst: population exactly quota(j)
            assert nxt >= quota(b, j + 1)
            # adverse integer rounding (own form): smallest integer population, largest integer loss,
            # smallest integer number of children per surviving parent
            m_int = (m_int - floor(Fr(b ** j, 2 * T * T))) * ceil(Fr(b, 200))
            assert m_int >= quota(b, j + 1)
            int_ok += 1
            trans += 1
p(f"B budgets + recurrence: n=1..40, 4 bases each, {trans} transitions all pass; "
  f"{ties} tight cases T^2=400^j (each with equality when m=quota(j)); integer-adverse chain {int_ok} pass")

# equality at the tight boundary, shown explicitly
n = 7; T = param(n); b = min_base(n); j = n - 1
assert T * T == 400 ** j and step(quota(b, j), b, j, T) == quota(b, j + 1)
p(f"B tight: n=7, j=6, T=20^6, b=minBase 7: (quota6 - b^6/(2T^2))*b/200 == quota7 exactly")

# history at the last transition with b = minBase n exactly: slack
for n in (1, 2, 5, 10, 40):
    b = min_base(n)
    p(f"B history slack n={n}: 1000(1000+4(n-1)) = {1000*(1000+4*(n-1))} << b (b has {len(str(b))} digits)")

# C. sizes of minBase
for n in (1, 2, 3, 4, 5, 6, 10, 20):
    b = min_base(n)
    which = "(32T^4)^5" if b == (32 * param(n) ** 4) ** 5 else "other"
    p(f"C minBase({n}): {len(str(b))} digits, leading {str(b)[:6]}..., dominant term {which}, T={param(n)}")
# large n: (32*20^(4(n-1)))^5 = 2^25 * 20^(20(n-1)); digits = floor(25 log10 2 + 20(n-1) log10 20) + 1
for n in (100, 1000, 80001, 100001):
    x = 25 * log10(2) + 20 * (n - 1) * log10(20)
    fr = x - floor(x)
    assert 1e-6 < fr < 1 - 1e-6                    # float error << 1e-6 at these sizes
    p(f"C minBase({n}) has {floor(x) + 1} digits (fractional part of log10 = {fr:.4f})")
# exact check of the formula against the integer at n = 30
n = 30; x = 25 * log10(2) + 20 * (n - 1) * log10(20)
assert len(str(min_base(n))) == floor(x) + 1

# D. small-T control: fixed T = 60000 for every depth
T = 60000
for b in (min_base(1),):
    first = None
    for j in range(1, 12):
        lb = step(quota(b, j), b, j, T)
        if lb <= 0 and first is None:
            first = j
    p(f"D fixed T=60000: grow's lower bound from m=quota(j) is <= 0 first at j={first} (the charge b^j/(2T^2) "
      f"exceeds quota(j)); quota(5)/b^5 = {float(quota(1,5)):.3e}, 1/(2T^2) = {1/(2*T*T):.3e}")
sw = sum(1 for n in range(1, 33) if Fr(1, 2 * 60000 ** 2) >= Fr(1, 2 * 200 ** n) + Fr(1, 400 ** n))
p(f"D check.py control recomputed: {sw} of n=1..32 with 1/(2*60000^2) >= density(n)")
cp_trans = sum(3 * (n - 1) for n in range(1, 33))
cp_ties = sum(3 for n in range(1, 33) if param(n) ** 2 == 400 ** (n - 1))
p(f"D check.py counts recomputed: 96 runs, {cp_trans} transitions, {cp_ties} ties T^2=400^j")

# E. mutants that must fail
res = []
# M1: T = max(60000, 20^(n-2)): recurrence fails at the last transition
n = 6; T = param(n, shift=2); b = min_base(n, shift=2); j = n - 1
bad = step(quota(b, j), b, j, T) < quota(b, j + 1)
res.append(("M1 param 20^(n-2), n=6, j=5", bad))
# M2: first coefficient 1 instead of 1/2: base case fails (start_count gives only b/200)
b = min_base(1)
res.append(("M2 quota c1=1: quota(1)=b/200+b/400 > b/200 (base fails)", quota(b, 1, c1=Fr(1)) > Fr(b, 200)))
# M3: loss charged twice (B/T^2) at the tight case
n = 5; T = param(n); b = min_base(n); j = 4
res.append(("M3 loss B/T^2 at T^2=400^4, n=5", step(quota(b, j), b, j, T, lossfac=Fr(1)) < quota(b, j + 1)))
# M4: one level more with the same T (j <= n+1): the transition j = n fails
for n in (4, 5, 9):
    T = param(n); b = min_base(n); j = n
    res.append((f"M4 extra level j=n+1, n={n}", step(quota(b, j), b, j, T) < quota(b, j + 1)))
m4room = [n for n in range(1, 12) if step(quota(min_base(n), n), min_base(n), n, param(n)) >= quota(min_base(n), n + 1)]
p(f"E M4 room: the extra level still follows for n in {m4room} (T=60000 exceeds 20^(n-1) there)")
# M5: strict count quota < #level: the chain of lower bounds gives only equality at the tight case
n = 7; T = param(n); b = min_base(n); j = 6
res.append(("M5 strict sign: lower bound == quota(7), strict not derivable", not (step(quota(b, j), b, j, T) > quota(b, j + 1))))
# M6: second rate 399 instead of 400 (more claimed): recurrence fails at tight case
n = 5; T = param(n); b = min_base(n); j = 4
res.append(("M6 quota second term 1/399^j: base quota(1) > b/200",
            quota(b, 1, r2=399) > Fr(b, 200)))
m6room = [jj for jj in range(1, 5) if step(quota(b, jj, r2=399), b, jj, T) >= quota(b, jj + 1, r2=399)]
p(f"E M6 room: with 1/399^j the recurrence alone still holds at j in {m6room} (n=5)")
# M7: rate 199 instead of 200 (more claimed): fails already at base
b = min_base(1)
res.append(("M7 quota first term 1/(2*199^j): base", quota(b, 1, r1=199) > Fr(b, 200)))
# room (cannot fail): dropping the history term or the threshold term from minBase
room1 = all(min_base(n, hist=False) == min_base(n) for n in range(1, 200))
room2 = all(min_base(n, thr=False) == min_base(n) for n in range(1, 200))
p(f"E room: dropping 1000(1000+4n) from minBase changes nothing for n<200: {room1}; "
  f"dropping 4.9e69: {room2} (both terms never bind)")
for name, ok in res:
    p(f"E {name}: {'FAILS as required' if ok else 'DOES NOT FAIL'}")
print("\n".join(out))
assert all(ok for _, ok in res)
