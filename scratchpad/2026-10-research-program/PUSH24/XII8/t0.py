import sys, os, random, math, cmath
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib8 import *
random.seed(1)
# 1. forms vs exact digits
bad = 0; tot = 0; zero = 0; minmargin_fail = {2: {}, 3: {}}
for trial in range(120):
    b = random.randint(12, 140); m = b - 1
    L = random.randint(8, 30); u = random.randint(1, L - 1); v = L - u
    a = random.randint(1, m); c = random.randint(0, m)
    if a == c: continue
    for deg in (2, 3):
        T = power_terms(L, a, c, v, deg); ex = exact_digits(b, a, c, u, v, deg)
        exps = sorted(T)
        for k in range(deg * L):
            estar = max(e for e in exps if e <= k)
            delta = k - estar
            r = rho(b, T, k, deg)
            if r == 0: zero += 1; continue
            ok = (form_digit(b, T, k, deg) == ex[k])
            need = 3 if deg == 2 else 4
            if delta >= need:
                tot += 1
                if not ok: bad += 1
            elif not ok:
                minmargin_fail[deg][delta] = minmargin_fail[deg].get(delta, 0) + 1
print('forms: tested', tot, 'bad', bad, 'rho=0 skipped', zero, 'failures below the margin:', minmargin_fail)
# 2. classes vs brute force
for G in (3, 4, 8, 9):
    for M in [p for p in range(11, 400) if isprime(p)]:
        m = G * M
        br = {x: in_class(G, x, m) for x in range(1, m) if in_class(G, x, m) is not None}
        cd = class_digits(G, M)
        assert br == cd, (G, M, br, cd)
print('class digits = brute force for all primes 11..400, G in 3,4,8,9')
# 3. U(jM) = D_T
mx = 0
for G in (3, 4, 8, 9):
    for M in (1009, 2003, 4001):
        m = G * M; b = m + 1; L = -(-b // 5)
        cd = sorted(class_digits(G, M))
        if len(cd) < 2: continue
        for _ in range(3):
            a, c = random.sample(cd, 2)
            u = random.randint(int(0.4 * L), int(0.6 * L)); v = L - u
            T3 = cube_coeffs(a, c, u, v)
            segs, sq = designated(a, c, u, v); T1, T2, n2 = windows(u, v)
            for name, lo, ln, X in segs:
                assert X == seg_sum(T3, lo), (name, X, seg_sum(T3, lo))
                k0 = lo + 4 + T1 - 1
                for j in range(1, 2 * G):
                    U = sum((T1 - abs(k)) / T1 ** 2 * cmath.exp(2j * math.pi * float((j * M * cube_phase(b, T3, k0 + k)) % 1)) for k in range(-T1 + 1, T1))
                    mx = max(mx, abs(abs(U) - DT(T1, j * X, G * m)))
print('max | |U(jM)| - D_T(jX/(Gm)) | =', mx)
