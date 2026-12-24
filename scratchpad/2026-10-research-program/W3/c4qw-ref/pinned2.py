# Second referee of W3/C4-QT.md: Part 2 (W0-W3), Corollary P'', the Y = {0} remark (my own program).
# Pinned definitions transcribed again here (Basic.lean / Statements.lean of the record).
import sys, math

def digits(b, n):
    out = []
    while n > 0:
        out.append(n % b); n //= b
    return out

def common_top(b, u, v, k):
    du, dv = digits(b, u), digits(b, v)
    if len(du) != len(dv):
        return []
    out = []
    for p, q in zip(reversed(du), reversed(dv)):
        if p != q:
            break
        out.append(p)
    return out[:k]

def params(b):
    L = (b + 3) // 5; s = L // 2; return L, s, L - 2 * s

def window(b, x, y):
    L, s, e = params(b); n = x * b ** s + y
    return [(n ** 3 // b ** (L + i)) % b for i in range(s)]

def low(b, n, k):
    return [(n // b ** i) % b for i in range(k)]

def in_A(b, n):
    rb = (b - 2) // 5 + 1
    return n < b ** rb and len(digits(b, n * n)) + len(digits(b, n ** 3)) == b and (n * n + n ** 3 - b * (b - 1) // 2) % (b - 1) == 0

def forced(b, x, y):
    L, s, e = params(b); B = b ** s; n = x * B + y
    return low(b, n * n, s) + low(b, n ** 3, s) + common_top(b, (x * B) ** 2, (x * B + B - 1) ** 2, s) + common_top(b, (x * B) ** 3, (x * B + B - 1) ** 3, s)

def join_passes(b, x, y):
    L, s, e = params(b); n = x * b ** s + y
    f = forced(b, x, y); w = window(b, x, y)
    return in_A(b, n) and len(f) == len(set(f)) and not (set(f) & set(w))

def product_rule(b, x, y):
    # Theorem P's right-hand side with the window replaced by win(y) = window(b, 0, y)
    L, s, e = params(b); B = b ** s; n = x * B + y
    D = common_top(b, (x * B) ** 2, (x * B + B - 1) ** 2, s) + common_top(b, (x * B) ** 3, (x * B + B - 1) ** 3, s)
    E = low(b, y * y, s) + low(b, y ** 3, s)
    wy = window(b, 0, y)
    return (in_A(b, n) and len(D) == len(set(D)) and len(E) == len(set(E)) and not (set(wy) & set(E))
            and not (set(D) & (set(E) | set(wy))) and not (set(D) & set(E)))

def T(b, x, y):
    L, s, e = params(b); return b ** (2 * s) * x ** 3 + 3 * b ** s * x * x * y + 3 * x * y * y

def main():
    out = []
    # W0, W3 and P'' exhaustive at b <= Bmax
    Bmax = int(sys.argv[1])
    w0f = w0m = w3f = w3m = 0; npairs = 0; nW = 0; nWnC = 0; pp_C = pp_W = pp_nW = 0; pp_mis = [0, 0, 0]
    for b in range(7, Bmax + 1):
        L, s, e = params(b); U, B = b ** (s + e), b ** s; M = b ** (2 * s + e)
        for x in range(U // b, U):
            for y in range(B):
                npairs += 1
                Wdef = window(b, x, y) == window(b, 0, y)
                t = T(b, x, y); rho = y ** 3 % b ** L
                # W0: T mod M in [-rho/B, (b^L - rho)/B) mod M  <=>  exists integer t0 = T mod M in that real interval
                tm = t % M
                crit = (tm * B < b ** L - rho) or ((tm - M) * B >= -rho)
                if crit != Wdef:
                    w0f += 1
                mut = (tm * B < b ** (L - 1) - rho) or ((tm - M) * B >= -rho)   # interval length b^(L-1)/B
                if mut != Wdef:
                    w0m += 1
                C = (tm == 0)
                if Wdef:
                    nW += 1
                if Wdef and not C:
                    nWnC += 1
                    K = math.gcd(t, M)
                    if not K < U:
                        w3f += 1
                    if not K < U // b:
                        w3m += 1
                # P'': on pairs with (C), with (W), and a sample of pairs without (W)
                if C or Wdef or (x + y) % 97 == 0:
                    jp, pr = join_passes(b, x, y), product_rule(b, x, y)
                    k = 0 if C else (1 if Wdef else 2)
                    [pp_C, pp_W, pp_nW][k]
                    if k == 0: pp_C += 1
                    elif k == 1: pp_W += 1
                    else: pp_nW += 1
                    if jp != pr:
                        pp_mis[k] += 1
        print('b=%d done' % b, flush=True)
    print('W0 (exhaustive, b in [7,%d], %d pairs): failures %d; mutant interval length b^(L-1): %d failures' % (Bmax, npairs, w0f, w0m))
    print('W3: pairs with (W) %d, with (W) and not (C) %d: K<U failures %d; mutant K<U/b failures %d' % (nW, nWnC, w3f, w3m))
    print("P'': JoinPasses vs product rule with win(y): pairs with (C) %d mismatches %d; (W) not (C) %d mismatches %d; sample without (W) %d mismatches %d (mutation: must be > 0)"
          % (pp_C, pp_mis[0], pp_W, pp_mis[1], pp_nW, pp_mis[2]))
    # W1: every valid x, b in [7, 40]
    w1f = w1m = 0; n1 = 0
    for b in range(7, 41):
        L, s, e = params(b); U, B = b ** (s + e), b ** s
        for x in range(U // b, U):
            n1 += 1
            Wd = window(b, x, 0) == window(b, 0, 0)
            C = (x ** 3 * b ** (3 * s)) % b ** (L + s) == 0
            pred = (x ** 3) % b ** e == 0
            if not (Wd == C == pred):
                w1f += 1
            if pred != ((x ** 3) % b ** (e + 1) == 0) and Wd:
                pass
            if Wd != ((x ** 3) % b ** (e + 1) == 0):
                w1m += 1
    print('W1: %d prefixes at b in [7,40]: failures %d; mutant b^(e+1) | x^3: %d failures' % (n1, w1f, w1m))
    # W2: X_W from its definition, checked against the pinned window, b in [7, 41]
    tot = 0; bad = 0; sizes = {}; mutbad = 0
    for b in range(7, 42):
        L, s, e = params(b); U, B = b ** (s + e), b ** s; t3 = 1 if b % 3 == 0 else 0
        XW = []; XWm = []
        for x in range(U // b, U):
            if (x ** 3) % b ** e == 0 and (3 * x * x) % b ** (s + e) == 0:
                XWm.append(x)
                if 3 * x * B <= b ** L - 2:
                    XW.append(x)
        sizes[b] = len(XW)
        for x in XW:
            tot += 1
            ok = (window(b, x, 0) == window(b, 0, 0) and window(b, x, 1) == window(b, 0, 1)
                  and ((x * B) ** 3) % b ** (L + s) == 0 and ((x * B + 1) ** 3 - 1) % b ** (L + s) != 0)
            if not ok:
                bad += 1
        for x in XWm:
            if window(b, x, 1) != window(b, 0, 1):
                mutbad += 1
    print('W2: |X_W| by base:', sizes)
    print('W2: %d prefixes checked against the pinned window: failures %d; mutant without the size condition: %d failures' % (tot, bad, mutbad))
    # smallest bases where W2 gives a rectangle with both sides >= 2
    print('W2: first b with |X_W| >= 2:', min(b for b in sizes if sizes[b] >= 2))
    # Remark (1): Y = {0}: X = {x valid : b^e | x^3}; smallest b with |X| > 18.72 b^(s+e/3) and > 8.33 b^(s+e/3)
    first = {}
    for b in range(7, 300001):
        L, s, e = params(b)
        if e != 1:
            continue
        m = 1; n = b; p = 2
        while p * p <= n:
            if n % p == 0:
                a = 0
                while n % p == 0:
                    n //= p; a += 1
                m *= p ** (-(-a // 3))
            p += 1
        if n > 1:
            m *= n
        # |X| = #multiples of m in [b^s, b^(s+1)); ratio |X| / b^(s+1/3) to within 1/b^(s+1/3)
        ratio = (1 - 1 / b) * b ** (2 / 3) / m
        for C, name in ((4 * 3 ** (2 / 3), 'PropT'), (4 * 3 ** (2 / 3) * 27 / 1729 ** (1 / 3), 'Tprime')):
            if ratio > C * 1.0001 and name not in first:
                first[name] = (b, m, ratio)
    print('Remark (1), Y = {0}: smallest b with |X| above 8.32 b^(s+1/3): %s; above 18.72 b^(s+1/3): %s' % (first.get('PropT'), first.get('Tprime')))

if __name__ == '__main__':
    main()
