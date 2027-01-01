# pr340 referee B: room / sufficient / reserve / mass / next_mass, exact integers and fractions (own code).
import sys
from fractions import Fraction as F

BMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 100
assert BMAX <= 600  # size limit


def desc(n, k):
    r = 1
    for j in range(k):
        r *= max(0, n - j)   # Nat.descFactorial is 0 once a factor reaches 0
    return r


def mass(b, n, d):
    return F(desc(n, 2 * d), b ** (2 * d))


def choices(z, k):           # natural subtraction, as CleanStep.choices
    a = max(0, z - k)
    return a * max(0, a - 1)


def room(b, n, d, slack=2):
    return b + 4 * d <= 2 * n + slack


cnt = dict(room=0, suff=0, suff_strong=0, reserve_fail=0, mass_fail=0, nm=0, nm_fail=0,
           r75=0, room_not75=0, notroom_mass_ok=0, m_2n1_suff_fail=0, m_dplus_suff_fail=0,
           m_23_suff_fail=0, m_2n3_mass_fail=0, m_2n3_reserve_fail=0)
first = {}
for b in range(2, BMAX + 1):
    for n in range(0, b + 1):
        # prefix products for reserve: b^k <= 2^k (n)_k for all k <= 2d
        lhs = [1]
        rhs = [1]
        for k in range(1, 2 * (b // 10 + 2) + 1):
            lhs.append(lhs[-1] * b)
            rhs.append(rhs[-1] * 2 * max(0, n - (k - 1)))
        okpref = []
        ok = True
        for k in range(len(lhs)):
            ok = ok and lhs[k] <= rhs[k]
            okpref.append(ok)
        for d in range(0, b // 10 + 2):
            inrange = d <= b // 10
            r = room(b, n, d)
            if inrange and 7 * b <= 10 * n:
                cnt['suff'] += 1
                assert r, (b, n, d)
                if b + 4 * d <= 2 * n:
                    cnt['suff_strong'] += 1
                if not room(b, n, d, 1):
                    cnt['m_2n1_suff_fail'] += 1
            if inrange and 2 * b <= 3 * n and not r:
                cnt['m_23_suff_fail'] += 1
                first.setdefault('m23', (b, n, d))
            if d == b // 10 + 1 and 7 * b <= 10 * n and not r:
                cnt['m_dplus_suff_fail'] += 1
                first.setdefault('dplus', (b, n, d))
            if not inrange:
                continue
            if r:
                cnt['room'] += 1
                if not okpref[2 * d]:
                    cnt['reserve_fail'] += 1
                if mass(b, n, d) < F(1, 4 ** d):
                    cnt['mass_fail'] += 1
            else:
                if d > 0 and mass(b, n, d) >= F(1, 4 ** d):
                    cnt['notroom_mass_ok'] += 1
            if 3 * b <= 4 * n:
                cnt['r75'] += 1
                assert r
            elif r:
                cnt['room_not75'] += 1
            # mutant: room with 2n+3 (one more slack): does mass / reserve fail?
            if room(b, n, d, 3) and not r:
                if mass(b, n, d) < F(1, 4 ** d):
                    cnt['m_2n3_mass_fail'] += 1
                    first.setdefault('2n3mass', (b, n, d))
                if not okpref[2 * d]:
                    cnt['m_2n3_reserve_fail'] += 1
                    first.setdefault('2n3res', (b, n, d))
        # next_mass: normalizer(i+1) = factor(i) normalizer(i), every n, i (exhausted alphabets included)
        for i in range(0, b // 10 + 3):
            cnt['nm'] += 1
            if mass(b, n, i + 1) != F(choices(n, 2 * i), b * b) * mass(b, n, i):
                cnt['nm_fail'] += 1

# one digit fewer than 7b/10 at b = 10d, and two fewer
one = all(room(10 * d, 7 * d - 1, d) for d in range(1, 61))
two = [d for d in range(1, 61) if room(10 * d, 7 * d - 2, d)]
one_2n1 = [d for d in range(1, 61) if room(10 * d, 7 * d - 1, d, 1)]
# least n with room at small d against 0.7b, at b = 10^6
b = 10 ** 6
least = {d: (b + 4 * d - 2 + 1) // 2 for d in (1, 50001, b // 10)}
print("BMAX", BMAX)
for k, v in cnt.items():
    print(k, v)
print("first mutant failures", first)
print("one fewer at b=10d passes for d<=60:", one, "; two fewer passes at d in", two)
print("room with 2n+1, one fewer passes at d in", one_2n1)
print("depleted b=10 n=5 d=1: p1 =", mass(10, 5, 1), "room:", room(10, 5, 1))
print("b=10^6: least n with room at d:", least, "(0.7b =", 7 * b // 10, ")")
