# PR 40 referee A: exact ends J, K (definitions of [C12], XII-14 Sec. 1) for selected digits of base b = 4P+1,
# by direct b-adic / long-division digit generation (no digit formulas used). Also the separation claims of
# four-bridge Sec. 4-5 for the same digits. Own code, standard library only. Usage: python3 -I ends40.py P
import sys, math

def isprime(n):
    if n < 2: return False
    i = 2
    while i * i <= n:
        if n % i == 0: return False
        i += 1
    return True

def low_digits(a, M, b):
    """b-adic digits of a/M (gcd(M,b)=1), least significant first."""
    Minv = pow(M, -1, b)
    while True:
        d = (a * Minv) % b
        yield d
        a = (a - d * M) // b

def high_digits(a, M, b):
    """digits 1,2,... after the point of a/M (0 <= a < M)."""
    r = a % M
    while True:
        r *= b
        yield r // M
        r %= M

def J_end(x, m, cap, seen):
    b = m + 1
    gs = low_digits(x * x, m * m, b); gc = low_digits(-x ** 3, m ** 3, b)
    used = []; v = 0
    while v < cap:
        s = next(gs); c = next(gc)
        if s == c or seen[s] or seen[c]: break
        seen[s] = 1; seen[c] = 1; used += (s, c); v += 1
    for u in used: seen[u] = 0
    return v

def K_end(x, m, cap, seen):
    b = m + 1
    sq = high_digits(x * x, m * m, b); cu = high_digits(x ** 3, m ** 3, b)
    # leading zeros
    sql = []; cul = []
    z2 = 0
    while True:
        d = next(sq); sql.append(d)
        if d == 0: z2 += 1
        else: break
    z3 = 0
    while True:
        d = next(cu); cul.append(d)
        if d == 0: z3 += 1
        else: break
    sqi = iter(sql); cui = iter(cul)
    def sq_digit_gen():
        for d in sql: yield d
        while True: yield next(sq)
    def cu_digit_gen():
        for d in cul: yield d
        while True: yield next(cu)
    S = sq_digit_gen(); C = cu_digit_gen()
    ns = 0; nc = 0   # number of digits consumed (digit index = count)
    used = []; u = 0; K = None
    while u < cap:
        u += 1
        ok = True
        # square digits up to index u-3, from z2+1
        while ns < u - 3:
            d = next(S); ns += 1
            if ns >= z2 + 1:
                if seen[d]: ok = False; break
                seen[d] = 1; used.append(d)
        if ok:
            while nc < u - 4:
                d = next(C); nc += 1
                if nc >= z3 + 1:
                    if seen[d]: ok = False; break
                    seen[d] = 1; used.append(d)
        if not ok:
            K = u - 1; break
    if K is None: K = cap
    for d in used: seen[d] = 0
    return max(K, 7), z2, z3

def centred(a, m):
    a %= m
    return a - m if a > m // 2 else a

if __name__ == '__main__':
    P = int(sys.argv[1]); assert isprime(P) and P % 3 == 2
    m = 4 * P; b = m + 1; L = -(-b // 5); cap = L - 1
    seen = bytearray(b + 1)
    cr = lambda c: pow(c % P, (2 * P - 1) // 3, P)   # cube root mod P (P = 2 mod 3)
    assert all(pow(cr(c), 3, P) == c % P for c in (2, 3, -5, 7))
    def lift(r, target_mod4):  # x = r mod P, x = target mod 4, 0 < x < m
        for x in (r, r + P, r + 2 * P, r + 3 * P):
            if x % 4 == target_mod4 % 4: return x
    digits = []
    # even digits
    for x, lab in ((m - 2, 'even m-2'), (2 * P - 2, 'even 2P-2 (special s\'=1)'), (2 * P + 2, 'even 2P+2 (special)'),
                   (2, 'even 2'), (4, 'even 4'), (m - 4, 'even m-4'), (2 * P, 'even 2P (P|x)'), (6, 'even 6')):
        digits.append((x, lab))
    # odd digits: exceptional and small
    for x, lab in ((1, 'odd 1'), (m - 1, 'odd m-1'), (3, 'odd 3'), (m - 3, 'odd m-3'), (2 * P - 1, 'odd 2P-1'), (2 * P + 1, 'odd 2P+1'), (P, 'odd P (P|x)')):
        digits.append((x, lab))
    # Case II: x^3 = tau (mod m), tau odd small
    for tau in (3, -3, 5, -5, 7, -7, 9, -9, 11, -11, 13, -13, 15, -15, 17, -17):
        x = lift(cr(tau), tau % 4); assert pow(x, 3, m) == tau % m
        digits.append((x, f'odd II tau={tau}'))
    # Case I: q x^3 = 2P A + tau, A odd  <=>  q x^3 = 2P + tau (mod 4P)
    for q in (1, 3, 5, 7):
        for tau in ((1, -1, 3, -3, 5, -5, 7, -7, 15, -15) if q == 1 else (1, -1, 3, -3, 5, -5)):
            if math.gcd(q, tau) != 1: continue
            r = cr(tau * pow(q, -1, P)); t4 = (2 * P + tau) * q % 4   # x = x^3 mod 4 and q^2 = 1 mod 4 (q odd)
            x = lift(r, t4)
            assert (q * x ** 3 - 2 * P - tau) % (4 * P) == 0
            digits.append((x, f'odd I q={q} tau={tau}'))
    print(f'P={P} m={m} b={b} L={L}; bars: even P/2+140={P/2+140}, odd 3P/10-150={3*P/10-150}', flush=True)
    for x, lab in digits:
        J = J_end(x, m, cap, seen); K, z2, z3 = K_end(x, m, cap, seen)
        bar = P / 2 + 140 if x % 2 == 0 else 3 * P / 10 - 150
        s = x * x % m
        sepI = min(abs(centred((i - j * P) * s, m)) for i in range(-5, 6) for j in range(1, 8) if j != 4)
        sepII = min(abs(centred(i * s, m)) for i in range(-35, 36) if i != 0)
        print(f'{lab:28s} x={x:>9d} J={J:>8d} K={K:>8d} (z2={z2},z3={z3}) max/P={max(J,K)/P:.5f} '
              f'below_bar={max(J,K) < bar} |s|_m={abs(centred(s,m))} sepI={sepI} sepII={sepII}', flush=True)
