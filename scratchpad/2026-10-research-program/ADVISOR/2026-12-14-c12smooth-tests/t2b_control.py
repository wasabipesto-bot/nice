"""t2b (control): same cases but only 2(h-1)+1 pairs, i.e. below the lemma's threshold; failures here show the test has power.
t2: stress test of the advisor's Lemma 1 (reflection progression), adversarial: rho close to its limits.
Random m, divisor D, M = m/D, j with gcd(jX, M) = 1 and jX(t-1) even, arbitrary X in [0, m^3) with jX mod m = +-R,
R up to the limit 4 rho < 1; h = least integer with 2 rho < h^2 * ||XM/D|| (the improved form (39)); then for many
translates of the class k0 (mod M) check that some pair (k0+iM, k0+iM+t), 0 <= i <= 2h, has equal cube digits."""
import random, math
random.seed(20261214)
def cubedig(X, m, b, k):
    den = m ** 3
    num = X * ((k * (k - 1) // 2) * m * m + k * m + 1)
    return b * (num % den) // den
cases = fails = 0; pairs_tot = pairs_eq = 0; hs = []
tries = 0
while cases < 1500 and tries < 200000:
    tries += 1
    m = random.randint(1000, 200000); b = m + 1
    divs = [d for d in range(2, int(m ** 0.5) + 1) if m % d == 0]
    divs += [m // d for d in divs]
    divs = [d for d in divs if 2 <= d <= m // 3]
    if not divs: continue
    D = random.choice(divs); M = m // D
    j = random.randint(1, 40)
    if math.gcd(j, M) != 1: continue
    t = D * j
    Rmax = (m * m - 1) // (4 * b * D)          # 4 b D R < m^2
    if Rmax < 1: continue
    R = random.randint(max(1, Rmax // 2), Rmax) * random.choice([1, -1])
    # X with jX = R mod m: need gcd(j, m) | R
    gj = math.gcd(j, m)
    if R % gj: continue
    X0 = (R // gj) * pow(j // gj, -1, m // gj) % (m // gj)
    X = X0 + (m // gj) * random.randrange(gj * m * m)
    if (j * X - R) % m: continue
    if math.gcd(X, M) != 1 or (j * X * (t - 1)) % 2: continue
    z = (X * M) % D; gam = min(z, D - z)
    if gam == 0: continue
    # rho = b D |eps| / m = b*D*|R|/m^2 (eps = R/m)
    h = 1
    while 2 * b * D * D * abs(R) >= h * h * m * m * gam: h += 1
    A = (j * X - R) // m                    # nearest integer to jX/m
    c0 = (j * X * (t - 1) // 2 + A) % M
    k0 = (-c0 * pow(j * X % M, -1, M)) % M if M > 1 else 0
    cases += 1; hs.append(h)
    for _ in range(40):
        base = k0 + M * random.randint(-3 * M, 3 * M)
        hh = h - 1 if h >= 2 else 0
        eqs = [cubedig(X, m, b, base + i * M) == cubedig(X, m, b, base + i * M + t) for i in range(2 * hh + 1)]
        pairs_tot += len(eqs); pairs_eq += sum(eqs)
        if not any(eqs):
            fails += 1
            if fails <= 5: print('FAIL', m, D, M, j, R, h, base)
print(f'cases {cases} (tries {tries}), translates {cases*40}, failures {fails}; pair collision rate {pairs_eq/pairs_tot:.3f}; '
      f'h: max {max(hs)}, mean {sum(hs)/len(hs):.2f}, h=1 in {hs.count(1)}')
