"""t5: the advisor's turn-2 example m = 2*151*163*193 = 9,500,618: (i) its own verification code (the finite cover and
every integer inequality); (ii) an independent check on real digits: for random digits with g <= 9, take the Dirichlet j
(least j <= 1544 with ||j*alpha|| <= 1/1545), the divisor chosen by the rule, build the centre class of Lemma 1A
(E = gcd(tX, m), L = m/E, B = tX/E, B k0 + A = 0 mod L) and check that among the S pairs (k, k+t) some pair has equal
cube digits, at several random translates; also check the actual curvature gamma against the claimed lower bound."""
from math import gcd
import random
m = 9500618; b = m + 1; N = (m + 9) // 10 - 6; J = 1544
rows = [(151, 31459, 3), (163, 29143, 3), (193, 24613, 5)]
for p, M, c in rows:
    assert 2 * p * M == m and pow(M, (p - 1) // 3, p) != 1
    if c == 5: assert pow(3, (p - 1) // 3, p) == 1
for d in [1, 2]:
    for j in range(1, J + 1):
        ch = [r for r in rows if j % r[0] == 0]; assert len(ch) <= 1
        p, M, c = ch[0] if ch else rows[0]
        D = 2 * p; a = D // d
        assert gcd(j, M) == 1 and gcd(a, M) == 1
        S = (N - a * j) // M; H = (S - 1) ** 2 // 4
        assert S >= 3 and 4 * b * D < m * (J + 1)
        assert 2 * b * D * a < m * (J + 1) * H * (c if d == 1 else 1)
print('(i) advisor verification code: all assertions pass')
random.seed(7)
den3 = m ** 3
def C(X, k):
    return b * ((X * ((k * (k - 1) // 2) * m * m + k * m + 1)) % den3) // den3
tested = fails = gbad = 0; minmargin = 9
while tested < 400:
    x = random.randrange(1, m)
    if any(x % p == 0 for p, _, _ in rows): continue
    X = x ** 3; d = gcd(X, m); Y = X // d
    # alpha = Y/m + Y(a-1)/2 with a = 2p/d: a even iff d = 1
    a_even = (d == 1)
    def dist(j):  # ||j alpha|| as a fraction R/(2m)
        num = (2 * (j * Y % m) + (m * ((j * Y * (1 if a_even else 0)) % 2))) % (2 * m)
        return min(num, 2 * m - num)
    j = next(j for j in range(1, J + 1) if dist(j) * (J + 1) <= 2 * m)
    ch = [r for r in rows if j % r[0] == 0]
    p, M, c = ch[0] if ch else rows[0]
    D = 2 * p; a = D // d; t = a * j
    E = gcd(t * X, m); assert E == D
    L = m // E; B = t * X // E
    W = B * (m * (t - 1) + 2); R = W % (2 * m); R = min(R, 2 * m - R)   # w = W/(2m)
    A = (W + m) // (2 * m)                                              # nearest integer to w
    k0 = (-A * pow(B, -1, L)) % L
    S = (N - t) // L
    z = (X * L) % E; gam = min(z, E - z)
    if gam * a < (c if d == 1 else 1) * E: gbad += 1                   # claimed gamma = gam/E >= c/a (odd x), 1/a (even x)
    H = (S - 1) ** 2 // 4
    # margin of (4): 2 rho < min(1-gamma, H gamma); rho = b R / (2m L)
    lhs = 2 * b * R / (2 * m * L); rhs = min(1 - gam / E, H * gam / E)
    minmargin = min(minmargin, rhs - lhs)
    for _ in range(3):
        base = k0 + L * random.randint(-10 ** 6, 10 ** 6)
        if not any(C(X, base + i * L) == C(X, base + i * L + t) for i in range(S)): fails += 1
    tested += 1
print(f'(ii) digits {tested}, progressions {3*tested}, without a collision {fails}; gamma below the claimed bound {gbad}; '
      f'min margin of (4) {minmargin:.4f}')
