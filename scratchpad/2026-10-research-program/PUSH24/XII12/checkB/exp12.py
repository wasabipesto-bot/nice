"""exp12.py -- referee B experiments 1 and 2: closed forms (Corollary 1) and the torus criterion (Lemma 3).
Usage: python3 exp12.py SEED"""
import sys, os, random, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as Fr
from refb import *

seed = int(sys.argv[1]) if len(sys.argv) > 1 else 1
rng = random.Random(seed)
t0 = time.time()

def pick_primes(lo, cnt, want1=True):
    out, M = [], lo
    have1 = False
    while len(out) < cnt:
        M += 1
        if not is_prime(M): continue
        if M % 3 == 1:
            if not want1 or have1: continue
            if M >= 3 * 10**6 and M % 9 == 1: continue
            if pow(3, (M - 1) // 3, M) != 1: continue
            have1 = True
        out.append(M)
    return out

ranges = {'1e4': pick_primes(10_000, 3), '1e6': pick_primes(1_000_000, 3), '6.6e8': pick_primes(660_000_000, 3)}
stats = dict(cf_cmp=0, cf_fail_in_range=0, excl_fail=dict(lowsq0=0, lowsq1=0, lowcu0=0, lowcu1=0, lowcu2=0),
             excl_cmp=0, ident=0, lemma1b_cmp=0, lemma1b_fail=0)
digits_used = []
for tag, Ms in ranges.items():
    for M in Ms:
        cls = class_digits(M)
        for (xp, t) in cls[:4]:
            D = setup(M, xp, t); m, b, x, X = D['m'], D['b'], D['x'], D['X']
            U = -(-13 * m // 100)
            digits_used.append((tag, M, xp, t))
            assert pow(D['r'], 3, M) == 3 % M
            # identities
            for k in [rng.randrange(-U - 5, U + 5) for _ in range(20)]:
                thC = Fr(X, m * m) + Fr(9 * t * k, m)
                assert Fk(D, k) == 3 * Qk(D, k) + thC
                assert (Qk(D, k) - (3 * t * (k * (k - 1) // 2) + D['Pp'] * k)) % M == 0
                for end in ('high', 'low'):
                    assert hk(D, k + 1, end) - hk(D, k, end) == Fr(3 * t, M)
                stats['ident'] += 1
            for end in ('high', 'low'):
                eta = b * (Fr(D['q']) + Fr(D['s'], m) if end == 'high' else Fr(D['al0']) + Fr(D['be'], m)) / m
                for p in [rng.randrange(0, U + 3) for _ in range(10)]:
                    v = eta + Fr(D['r'] * p % M, M)
                    assert yp(D, p, end) == v - (v.numerator // v.denominator)
            # literal digits: low positions 0..nlo-1, high indices 0..nhi-1
            nlo = min(U, 1500 if M < 10**5 else 600)
            ls = badic_digits(x * x, 2, m, nlo)
            lc = badic_digits(-X, 3, m, nlo)
            assert ls == badic_rec(x * x, 2, m, nlo) and lc == badic_rec(-X, 3, m, nlo)
            for j in range(nlo):
                cs = floor_rho_mod(Sp(D, j + 1, 'low'), D)
                cc = floor_rho_mod(Fk(D, -j - 1), D)
                if j >= 2:
                    stats['cf_cmp'] += 1
                    if cs != ls[j]: stats['cf_fail_in_range'] += 1; print('FAIL lowsq', M, xp, j)
                else:
                    stats['excl_cmp'] += 1
                    if cs != ls[j]: stats['excl_fail']['lowsq%d' % j] += 1
                if j >= 3:
                    stats['cf_cmp'] += 1
                    if cc != lc[j]: stats['cf_fail_in_range'] += 1; print('FAIL lowcu', M, xp, j)
                else:
                    stats['excl_cmp'] += 1
                    if cc != lc[j]: stats['excl_fail']['lowcu%d' % j] += 1
            nhi = min(U, 1500 if M < 10**5 else 400)
            for i in range(nhi):
                stats['cf_cmp'] += 2
                if floor_rho_mod(Sp(D, i, 'high'), D) != real_digit(x * x, 2, m, i): stats['cf_fail_in_range'] += 1; print('FAIL hisq', M, xp, i)
                if floor_rho_mod(Fk(D, i), D) != real_digit(X, 3, m, i): stats['cf_fail_in_range'] += 1; print('FAIL hicu', M, xp, i)
            # random positions across the whole window: closed form vs elementary digits
            for _ in range(200):
                i = rng.randrange(0, U + 1); j = rng.randrange(2, U); jc = rng.randrange(3, U)
                stats['cf_cmp'] += 4
                if floor_rho_mod(Sp(D, i, 'high'), D) != real_digit_mod(x * x, 2, m, i): stats['cf_fail_in_range'] += 1; print('FAIL hisq*', M, xp, i)
                if floor_rho_mod(Fk(D, i), D) != real_digit_mod(X, 3, m, i): stats['cf_fail_in_range'] += 1; print('FAIL hicu*', M, xp, i)
                if floor_rho_mod(Sp(D, j + 1, 'low'), D) != badic_digit_formula(x * x, 2, m, j): stats['cf_fail_in_range'] += 1; print('FAIL losq*', M, xp, j)
                if floor_rho_mod(Fk(D, -jc - 1), D) != badic_digit_formula(-X, 3, m, jc): stats['cf_fail_in_range'] += 1; print('FAIL locu*', M, xp, jc)
            # Lemma 1(b) formula vs literal b-adic digits at the literal positions
            for j in range(2, nlo):
                stats['lemma1b_cmp'] += 1
                if badic_digit_formula(x * x, 2, m, j) != ls[j]: stats['lemma1b_fail'] += 1
                if j >= 3:
                    stats['lemma1b_cmp'] += 1
                    if badic_digit_formula(-X, 3, m, j) != lc[j]: stats['lemma1b_fail'] += 1
sys.stdout.flush()
print('EXP1 primes', ranges)
print('EXP1 digits', len(digits_used), digits_used)
print('EXP1', stats, 'time %.1f' % (time.time() - t0), flush=True)

# ---------------- experiment 2: the criterion, both directions ----------------
def digit_cube(D, k, end):
    m, X = D['m'], D['X']
    return real_digit_mod(X, 3, m, k) if end == 'high' else badic_digit_formula(-X, 3, m, -k - 1)
def digit_sq(D, p, end):
    m, x = D['m'], D['x']
    return real_digit_mod(x * x, 2, m, p) if end == 'high' else badic_digit_formula(x * x, 2, m, p - 1)

def criterion(D, k, p, end):
    """returns (exists n with (2) and (3), number of such n)"""
    M, m, b = D['M'], D['m'], D['b']
    h = hk(D, k, end); y = yp(D, p, end); rho = Fr(b, m)
    n0 = (D['r'] * p - Qk(D, k)) % M
    # 3n must be within about 1 of h: scan the residue class n0 + M z for z near (h/3 - n0)/M
    zc = int((h / 3 - n0) / M)
    hits = 0
    for z in range(zc - 3, zc + 4):
        n = n0 + M * z
        v = y + rho * (h - 3 * n)
        if 0 <= v < 1: hits += 1
    return hits > 0, hits

st2 = dict(pairs=0, eq=0, crit=0, agree=0, disagree=0, multi=0, constructed=0, constructed_ok=0)
for tag in ('1e4', '1e6'):
    for M in ranges[tag][:2]:
        for (xp, t) in class_digits(M)[:2]:
            D = setup(M, xp, t); m = D['m']; U = -(-13 * m // 100)
            for end in ('high', 'low'):
                Kw = range(2, U - 4) if end == 'high' else range(-U, -3)
                Pw = range(1, U - 3) if end == 'high' else range(3, U + 1)
                # (a) random pairs
                for _ in range(600):
                    k = rng.choice(Kw); p = rng.choice(Pw)
                    eq = digit_cube(D, k, end) == digit_sq(D, p, end)
                    c, hits = criterion(D, k, p, end)
                    st2['pairs'] += 1; st2['eq'] += eq; st2['crit'] += c; st2['multi'] += hits > 1
                    st2['agree' if eq == c else 'disagree'] += 1
                # (b) constructed pairs with (2) and (3): pick k, n near h/3, p from rp = Q + n
                rinv = pow(D['r'], -1, M)
                for _ in range(300):
                    k = rng.choice(Kw); h = hk(D, k, end)
                    n = int(h / 3) + rng.randrange(-1, 2)
                    p0 = rinv * (Qk(D, k) + n) % M
                    for p in (p0, p0 - M, p0 + M):
                        if p in Pw:
                            v = yp(D, p, end) + Fr(D['b'], m) * (h - 3 * n)
                            if 0 <= v < 1:
                                st2['constructed'] += 1
                                st2['constructed_ok'] += digit_cube(D, k, end) == digit_sq(D, p, end)
                # (c) all equal pairs in the windows (M ~ 1e4 only): criterion must hold
                if tag == '1e4':
                    cd = {}
                    for k in Kw: cd.setdefault(digit_cube(D, k, end), []).append(k)
                    for p in Pw:
                        for k in cd.get(digit_sq(D, p, end), []):
                            c, hits = criterion(D, k, p, end)
                            st2['pairs'] += 1; st2['eq'] += 1; st2['crit'] += c
                            st2['agree' if c else 'disagree'] += 1
print('EXP2', st2, 'time %.1f' % (time.time() - t0))
