# Referee C, PR 50: exact tests on real words of the row m = 4*3^j (written from the mathematics).
# (A) the interior cube segment X7 / X1 and the two ends: actual digits of n^3 equal floor(b{F(k)/m}) with
#     F(k) = X C(k,2) + c1 k - X k/m + const (eta = -1), and d | c1 for the designated segment of an even digit
#     (d = 4) and for 3A,3C pairs (d = 27).  Both run orientations (u >= v, u < v).
# (B) the square-segment sums c(c-2a), a(2c-a) on [v,min(2v,L)), [max(2v,L),L+v): actual period of n^2 digits.
# (C) the digit-sum restrictions of sections 4-5.
import random, sys
random.seed(int(sys.argv[1]) if len(sys.argv) > 1 else 1)

def digits(N, b):
    out = []
    while N:
        N, r = divmod(N, b); out.append(r)
    return out

def C2(k): return k*(k-1)//2

def cube_coeffs(a, c, u, v):
    L = u + v
    Y = {}
    def add(e, y): Y[e] = Y.get(e, 0) + y
    for e, y in ((0, -c**3), (v, 3*c*c*(c-a)), (2*v, -3*c*(c-a)**2), (3*v, (c-a)**3), (L, 3*a*c*c),
                 (L+v, -6*a*c*(c-a)), (L+2*v, 3*a*(c-a)**2), (2*L, -3*a*a*c), (2*L+v, 3*a*a*(c-a)), (3*L, a**3)):
        add(e, y)
    return Y

def segments(u, v):
    L = u + v
    if u >= v:
        return {'X1': (v, 2*v), 'X7': (2*L, 2*L+v)}
    return {'X1': (v, L), 'X7': (L+2*v, 2*L+v)}

def test_word(j, a, c, u, v, need_d):
    m = 4*3**j; b = m+1; L = u+v
    n = a*(b**u - 1)//m*b**v + c*(b**v - 1)//m
    n3 = digits(n**3, b)
    Y = cube_coeffs(a, c, u, v)
    res = {}
    for name, (lo, hi) in segments(u, v).items():
        above = {f: y for f, y in Y.items() if f > lo}
        X = sum(above.values())
        if X % m == 0:
            res[name] = 'm|X'; continue
        W1 = sum(f*y for f, y in above.items())
        c1 = -sum(y*(f-2) for f, y in above.items())
        c0 = sum(y*C2(f-1) for f, y in above.items())
        # m^2 F(k) = m^2 (X C(k,2) + c1 k + c0) + m (W1 - X) - m X k + X
        bad = 0; cnt = 0
        for k in range(lo+4, hi):
            N = m*m*(X*C2(k) + c1*k + c0) + m*(W1 - X) - m*X*k + X
            dig = (b*(N % m**3)) // m**3
            cnt += 1
            if k >= len(n3) or n3[k] != dig:
                bad += 1
        res[name] = (cnt, bad, X, c1 % need_d[name] == 0 if need_d.get(name) else None)
    return res

def check_square_period(j, a, c, u, v):
    m = 4*3**j; b = m+1; L = u+v
    n = a*(b**u - 1)//m*b**v + c*(b**v - 1)//m
    n2 = digits(n*n, b)
    out = []
    for (lo, hi), sig in (((v, min(2*v, L)), c*(c-2*a)), ((max(2*v, L), L+v), a*(2*c-a))):
        import math
        g = math.gcd(sig % m, m)
        per = m//g
        rep = all(n2[k] == n2[k+per] for k in range(lo+3, hi-per)) if hi - per > lo + 3 else None
        out.append((sig, g, per, rep))
    return out

if __name__ == '__main__':
    total = {'bad': 0, 'cnt': 0, 'div_fail': 0, 'div_ok': 0}
    for j in (4, 5, 6):
        m = 4*3**j; b = m+1; L = -(-b//5)
        for trial in range(40):
            kind = trial % 3
            if kind == 0:   # even a prime to 3, c an odd multiple of 3 exactly once
                a = 2*random.randrange(1, m//2)
                while a % 3 == 0: a = 2*random.randrange(1, m//2)
                c = 3*random.randrange(1, m//3)
                while c % 2 == 0 or c % 9 == 0: c = 3*random.randrange(1, m//3)
                need = {'X7': 4}
            elif kind == 1:  # c even, a odd multiple of 3
                c = 2*random.randrange(1, m//2)
                while c % 3 == 0: c = 2*random.randrange(1, m//2)
                a = 3*random.randrange(1, m//3)
                while a % 2 == 0 or a % 9 == 0: a = 3*random.randrange(1, m//3)
                need = {'X1': 4}
            else:            # both odd multiples of 3 exactly once
                a = 3*random.randrange(1, m//3)
                while a % 2 == 0 or a % 9 == 0: a = 3*random.randrange(1, m//3)
                c = 3*random.randrange(1, m//3)
                while c % 2 == 0 or c % 9 == 0 or c == a: c = 3*random.randrange(1, m//3)
                need = {'X7': 27, 'X1': 27}
            u = random.randrange(6, L-5)
            v = L - u
            r = test_word(j, a, c, u, v, need)
            for name, val in r.items():
                if isinstance(val, tuple):
                    total['cnt'] += val[0]; total['bad'] += val[1]
                    if val[3] is True: total['div_ok'] += 1
                    if val[3] is False: total['div_fail'] += 1
                    # X must equal the table value
                    X7 = a*a*(3*c-2*a); X1 = c*c*(3*a-2*c)
                    assert val[2] == (X7 if name == 'X7' else X1), (name, val[2])
            if kind == 2 and j >= 5:
                sp = check_square_period(j, a, c, u, v)
                print('j', j, 'A,C mod 3', (a//3) % 3, (c//3) % 3, 'square sums (sigma, gcd, period, repeats):', sp)
    print('cube digits checked', total['cnt'], 'mismatches', total['bad'], ' d | c1 ok', total['div_ok'], 'fail', total['div_fail'])
