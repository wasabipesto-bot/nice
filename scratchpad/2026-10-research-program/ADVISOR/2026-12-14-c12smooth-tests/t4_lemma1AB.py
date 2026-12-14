"""t4: stress test of the advisor's Lemma 1A (arbitrary displacement t, spacing L = m/gcd(tX, m), condition
2 rho < min(1 - gamma, H_S gamma)) and Lemma 1B (gamma = 0: rho < 1/2 and (S-1) lambda > rho), with S the least number
of centres the lemma allows; random translates of the centre class.  Control: S - 1 centres."""
import random, math
random.seed(1214)
def C(X, m, b, k):
    den = m ** 3
    return b * ((X * ((k * (k - 1) // 2) * m * m + k * m + 1)) % den) // den
stats = {'A': [0, 0, 0, 0], 'B': [0, 0, 0, 0]}   # cases, fails, control progressions, control fails
tries = 0
while (stats['A'][0] < 1200 or stats['B'][0] < 300) and tries < 3_000_000:
    tries += 1
    m = random.randint(500, 60000); b = m + 1
    divs = [d for d in range(1, m // 2 + 1) if m % d == 0] if m < 0 else None
    # random divisor via random small factor trial
    D = 1
    for p in (2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 16, 18, 24, 27, 32, 36, 64):
        if m % p == 0 and random.random() < 0.5: D = max(D, p)
    t = D * random.randint(1, 60)
    X = random.randrange(m ** 3)
    E = math.gcd(t * X, m); L = m // E; B = t * X // E
    W = B * (m * (t - 1) + 2); q = 2 * m; R = W % q; R = min(R, q - R)   # w = W/q, |eps| = R/q
    rho = b * R / (q * L)
    z = (X * L) % E; gam = min(z, E - z) / E
    A = (W + m) // q
    k0 = (-A * pow(B, -1, L)) % L if L > 1 else 0
    if gam > 0:
        if not (2 * rho < 1 - gam): continue
        S = 3
        while ((S - 1) ** 2 // 4) * gam <= 2 * rho and S < 80: S += 1
        if S >= 80 or stats['A'][0] >= 1200: continue
        key = 'A'
    else:
        if not rho < 0.5 or stats['B'][0] >= 300: continue
        num = b * X * (2 * m * k0 + m * (L - 1) + 2); den = 2 * m * E
        lam = (num % den); lam = min(lam, den - lam) / den
        if lam == 0: continue
        S = 2
        while (S - 1) * lam <= rho and S < 80: S += 1
        if S >= 80: continue
        key = 'B'
    st = stats[key]; st[0] += 1
    for _ in range(10):
        base = k0 + L * random.randint(-5 * m, 5 * m)
        eq = [C(X, m, b, base + i * L) == C(X, m, b, base + i * L + t) for i in range(S)]
        if not any(eq): st[1] += 1; print('FAIL', key, m, t, X % m, S)
        if S >= 3 or key == 'B':
            st[2] += 1
            if not any(eq[:S - 1]): st[3] += 1
print('tries', tries)
for k, (n, f, cn, cf) in stats.items():
    print(f'Lemma 1{k}: cases {n}, progressions {10*n}, without a collision {f}; control (S-1 centres): {cf} of {cn} without a collision')
