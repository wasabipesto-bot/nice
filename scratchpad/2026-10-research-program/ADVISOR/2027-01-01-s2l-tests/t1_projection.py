"""Turn 1 tests. (A) the advisor's prediction (19), run as given but with exact integer phases;
(B) identity (4): gamma_h(c) depends only on c mod 8 (c odd), h = 3..11;
(C) identity (6) with a random function U of n^2 mod b^s, complete modulus 2^h*ell^s, small b.
Standard library only; one thread."""
import cmath, math, random, sys

def gam(h, c):
    Q = 1 << h
    return sum(cmath.exp(2j*math.pi*((c*t*t) % Q)/Q) for t in range(Q)) / Q

part = sys.argv[1]
if part == "A":
    Q = 4096
    roots = [cmath.exp(2j*math.pi*k/Q) for k in range(Q)]
    g = sum(roots[(n*n) % Q] for n in range(Q)) / Q
    print("gamma", g, "abs", abs(g), "2^-5.5", 2**-5.5)
    for b in [10, 14, 22, 34, 38]:
        ell = b // 2; m = ell*ell; B = b*b; N = Q*m
        lhs = sum(roots[(n*n - (n*n % B)) % Q] for n in range(N)) / N / g
        inv4 = pow(4, -1, m)
        rhs = sum(roots[(-4*((v*v*inv4) % m)) % Q] for v in range(m)) / m
        lower = math.cos(math.pi*(B-1)/Q)
        print(b, "lhs %.9f%+.9fi" % (lhs.real, lhs.imag), "rhs %.9f%+.9fi" % (rhs.real, rhs.imag),
              "diff %.2e" % abs(lhs-rhs), "|lhs| %.4f" % abs(lhs), "cos bound %.4f" % lower)
elif part == "B":
    worst = 0.0
    for h in range(3, 12):
        for c in range(1, 1 << h, 2):
            worst = max(worst, abs(gam(h, c) - gam(h, c % 8)))
        print("h", h, "max |gamma(c)-gamma(c mod 8)| so far %.2e" % worst, "|gamma(1)|*2^((h-1)/2) = %.6f" % (abs(gam(h, 1))*2**((h-1)/2)))
elif part == "C":
    random.seed(1)
    for (b, h) in [(10, 5), (10, 6), (14, 5), (22, 4)]:
        ell = b // 2; s = h - 3; Bs = b**s; mod = (1 << h) * ell**s
        U = {}
        def u(x):
            if x not in U:
                U[x] = cmath.exp(2j*math.pi*random.random())*random.random()
            return U[x]
        for c in (1, 3, 5, 7, 2**h - 1):
            lhs = sum(cmath.exp(2j*math.pi*((c*n*n) % (1 << h))/(1 << h))*u((n*n) % Bs) for n in range(mod)) / mod
            Z = []
            for v in range(ell**s):
                # Z = 0 mod 2^s, Z = v^2 mod ell^s, 0 <= Z < b^s
                Zv = next(z for z in range(0, Bs, 1 << s) if z % ell**s == (v*v) % ell**s)
                Z.append(Zv)
            rhs = gam(h, c) * sum(u(z) for z in Z) / ell**s
            print("b", b, "h", h, "c", c, "|lhs-rhs| %.2e" % abs(lhs-rhs), "|lhs| %.4e" % abs(lhs))
