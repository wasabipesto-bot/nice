# Referee B, pull request 266: exact arithmetic of the error control, the telescoped sum and the final constants.
# Standard library only; exact integers and fractions. Size limits are fixed in the loops below.
import random
from fractions import Fraction as F

print('--- small: (2*p*(pR))^N <= p^i whenever (a+3)N <= i, R <= p^a (grid)')
bad = 0; checked = 0; sharp = 0
for p in range(2, 14):
    for a in range(0, 3):
        for R in range(1, min(p**a, 40) + 1):
            for N in range(1, 5):
                i0 = (a + 3) * N
                for i in range(i0, i0 + 4):
                    checked += 1
                    if (2 * p * p * R)**N > p**i:
                        bad += 1
                if (2 * p * p * R)**N > p**(i0 - 1):
                    sharp += 1
print('checked', checked, 'failures', bad, 'cases where i0-1 would already fail', sharp)
p, R, N = 2, 1, 2
for i, E in ((4, F(1, 4)), (6, F(1, 8))):
    print('p=2 R=1 N=2 i=%d E=%s: E^N<=p^-i %s; 2E<=1/b %s; 2E<=1/(pb) %s (equality %s); (a+3)N<=i with a=0: %s' % (
        i, E, E**N <= F(1, p**i), 2 * E <= F(1, p * R), 2 * E <= F(1, p * p * R), 2 * E == F(1, p * p * R), 3 * N <= i))

print('--- telescope on synthetic sequences (exact), including s = d and s = d + 1')
random.seed(266)
tel_fail = 0; tel_n = 0; tight = 0
for trial in range(3000):
    d = random.randint(0, 6); s = d + random.choice([0, 0, 1, 2, 5, 9])
    Lc = F(random.randint(0, 50), random.randint(1, 30))
    f = {d: F(random.randint(-20, 20), random.randint(1, 9))}
    for i in range(d, s):
        f[i + 1] = f[i] - Lc + F(random.randint(0, 3), random.randint(1, 5)) * random.choice([0, 1])
    tel_n += 1
    lhs = f[d] - (s - d) * Lc
    if not lhs <= f[s]:
        tel_fail += 1
    if lhs == f[s]:
        tight += 1
print('sequences', tel_n, 'failures', tel_fail, 'with equality', tight)
# the shifted-sum mutant: lower depths i-n for d <= i < s; with n+1 <= d the lowest is d-n >= 1
for (d, s, n) in ((801, 801, 800), (801, 802, 800), (801, 900, 800), (1000, 1500, 13)):
    js = [i - n for i in range(d, s)]
    print('d=%d s=%d n=%d: number of steps %d, lower depths %s..%s' % (d, s, n, len(js), (min(js) if js else '-'), (max(js) if js else '-')))

print('--- projection total: (s-d)/(p*pR) <= 1/(8p) iff 8(s-d) <= pR; 1/b per step gives (s-d)/b up to 1/8')
for (p, R, s, d) in ((5, 8, 5, 1), (7, 8, 7, 0), (11, 3, 4, 2)):
    tot = F(s - d, p * p * R)
    print(p, R, s, d, '8s<=pR', 8 * s <= p * R, 'total', tot, '<= 1/(8p):', tot <= F(1, 8 * p), ' old per-step 1/b total', F(s - d, p * R))

print('--- final constants at X = log p >= 10000 (exact integer forms)')
X = 10000
print('(X/20)^5 =', (X // 20)**5, ' 30 X^3 =', 30 * X**3, ' ratio', F((X // 20)**5, 30 * X**3))
# smallest X where (X/20)^5 >= 30 X^3: X^2 >= 30*20^5 = 96,000,000
print('X^2 >= 30*20^5 =', 30 * 20**5, '; least integer X:', next(x for x in range(9000, 11000) if x * x >= 30 * 20**5))
# rate_cost: s c <= (K/8)(L X + 2) with K <= X/100 and L <= X: <= (X/800)(X^2+2) <= X^3
print('(X/800)(X^2+2) <= X^3:', F(X, 800) * (X**2 + 2) <= X**3)
# startup: (n+1)U+1 <= p^2 N* when U <= p N*, n+1 <= p-1, N* >= 1: p(n+1)N* + 1 <= p(p-1)N* + pN* = p^2 N*
for (pp, n, Ns) in ((5, 3, 1), (11, 9, 7), (10**6, 800, 10**9)):
    U = pp * Ns
    print('startup p=%d n=%d N*=%d: (n+1)U+1=%d <= p^2N*=%d %s' % (pp, n, Ns, (n + 1) * U + 1, pp * pp * Ns, (n + 1) * U + 1 <= pp * pp * Ns))
# lower bounds on coeff n M from its second term (4n+1)*2n(M+1)*(2+4*3^(2(n+1)))*n (C4.64 definition, exact)
for n in (13, 800, 1129):
    M = 4
    second = (4 * n + 1) * (2 * n * (M + 1)) * (2 + 4 * 3**(2 * (n + 1))) * n
    print('n=%d M=4: coeff >= %d-digit integer (leading %s); 100*coeff >= 10^%d' % (n, len(str(second)), str(second)[:4], len(str(100 * second)) - 1))
for (a, n, H) in ((8, 800, 1), (0, 13, 1), (9, 1129, 10)):
    L = (a + 1) * (n + 46)
    print('a=%d n=%d H=%d: 10000*H*L = %d' % (a, n, H, 10000 * H * L))
