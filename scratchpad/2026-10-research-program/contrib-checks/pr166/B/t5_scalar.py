# PR 166 referee B, test T5: the scalar inequalities of sections 1-3 over every base 2 <= b <= 10^6,
# and the numerical constants (margins printed). Mutants: Gamma <= 3.5F, 2*3^omega <= 8Ft, F <= t/2.
import math
LIM = 10 ** 6
spf = list(range(LIM + 1))
for i in range(2, int(LIM ** 0.5) + 1):
    if spf[i] == i:
        for j in range(i * i, LIM + 1, i):
            if spf[j] == j:
                spf[j] = i
fails = dict(gam=0, two=0, ft=0, mg=0, mt=0, mf=0)
worst = dict(gam=0.0, two=0.0, ft=0.0)
for b in range(2, LIM + 1):
    n, ps = b, []
    while n > 1:
        p = spf[n]; ps.append(p)
        while n % p == 0:
            n //= p
    w = len(ps)
    F = 1.5 ** max(0, w - 2)
    t = b ** (1 / 3)
    G = math.sqrt(2) * math.prod(1 + p ** -0.5 for p in ps)
    if G > 4 * F: fails['gam'] += 1
    if G > 3.5 * F: fails['mg'] += 1
    if 2 * 3 ** w > 48 * F * t: fails['two'] += 1
    if 2 * 3 ** w > 8 * F * t: fails['mt'] += 1
    if F > t: fails['ft'] += 1
    if F > t / 2: fails['mf'] += 1
    worst['gam'] = max(worst['gam'], G / (4 * F)); worst['two'] = max(worst['two'], 2 * 3 ** w / (48 * F * t))
    worst['ft'] = max(worst['ft'], F / t)
print('bases 2..10^6:', fails, {k: round(v, 4) for k, v in worst.items()})
pi = math.pi
consts = [
    ('(pi^2/4)*6 <= 15 (W/J term)', (pi ** 2 / 4) * 6, 15),
    ('(pi^2/4)*4*2 <= 20 (main term)', (pi ** 2 / 4) * 8, 20),
    ('pi^4 sqrt2/8 <= 18 (third term)', pi ** 4 * math.sqrt(2) / 8, 18),
    ('15 b^3 <= 6 b^4.5 at b=2', 15 * 8, 6 * 2 ** 4.5),
    ('20/(1-24/64) = 32', 20 / (1 - 24 / 64), 32),
    ('1024*3 <= 4096', 3072, 4096),
    ('(32/48)^2 <= 1/2', (32 / 48) ** 2, 0.5),
    ('18*(1/2)^2*(1/8) = 9/16', 18 * 0.25 / 8, 9 / 16),
    ('(9/16)^3 <= 1 (bT^3 <= B at B >= b^8)', (9 / 16) ** 3, 1),
    ('(2/5^(1/3))(2/7^(1/3)) < 2', 2 / 5 ** (1 / 3) * 2 / 7 ** (1 / 3), 2),
    ('18/6^(1/3) <= 48 (omega=2 worst)', 18 / 6 ** (1 / 3), 48),
    ('(12*4096)^(1/3) <= 37', (12 * 4096) ** (1 / 3), 37),
    ('5*(8*4096)^(1/3) <= 160', 5 * (8 * 4096) ** (1 / 3), 160.0000001),
    ('262*64/32 = 524', 262 * 64 / 32, 524),
    ('(256+48+256) <= 576', 560, 576),
    ('3^(7/3) < 13', 3 ** (7 / 3), 13),
    ('1024*13 < 16000', 1024 * 13, 16000),
    ('2^8 * 2^8 <= 1000 * 2^(1/3) * 256 (b=2,s=8)', 256 * 256, 1000 * 2 ** (1 / 3) * 256),
    ('Gamma(2,3) = sqrt2(1+2^-.5)(1+3^-.5) < 4', math.sqrt(2) * (1 + 2 ** -0.5) * (1 + 3 ** -0.5), 4),
    ('1 + 5^-1/2 <= 3/2', 1 + 5 ** -0.5, 1.5),
]
for name, lhs, rhs in consts:
    print(f'{"ok " if lhs <= rhs else "FAIL"} {name}: {lhs:.6f} vs {rhs:.6f}')
# b^7 < 171 only at b = 2 (B < 171 b with s >= 8)
print('b with b^7 < 171:', [b for b in range(2, 10) if b ** 7 < 171])
