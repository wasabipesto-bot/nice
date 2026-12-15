"""XII8 reading C: classes (Lemma 6), Lemma 7, Lemma A arithmetic, Corollary A, Lemma 8 supremum (own scheme)."""
import math, sys, random
from fractions import Fraction
sys.path.insert(0, sys.argv[1])
from cls import isprime, klass, brute, TAU
PI = math.pi
def F(t):
    t = abs(t); return 0.0 if t >= 2 else (2-t+math.sin(PI*t)/PI)/4
def sinc(x): return 1.0 if x == 0 else math.sin(PI*x)/(PI*x)
part = sys.argv[2]
if part == 'cls':
    bad = 0; n = 0; prod_bad = 0; l7bad = 0; l7n = 0
    for G in (3, 8, 9, 4):
        for M in [p for p in range(5, 260) if isprime(p)]:
            m = G*M
            K = klass(G, M); Kb = brute(G, M)
            n += 1
            if K != Kb: bad += 1; print("class mismatch", G, M)
            ks = sorted(K)
            for x in ks:
                if x % M == 0 or math.gcd(x*x, m) >= m: prod_bad += 1
                for y in ks:
                    for z in ks:
                        if (x*y*z) % G: prod_bad += 1
            for a in ks:
                c = m-a
                if c not in K or K[c] != -K[a]: l7bad += 1; continue
                l7n += 1
                X1 = 3*a*c*c-2*c**3; X5 = a**3+3*a*c*c-6*a*a*c; X7 = 3*a*a*c-2*a**3; X3 = c**3-6*a*c*c+3*a*a*c
                Gm = G*m
                ex = (5*a**3, 4*m-5*a**3 if G == 8 else -5*a**3, 10*a**3, -10*a**3)
                for X, E in zip((X1, X7, X5, X3), ex):
                    if (X-E) % Gm: l7bad += 1
                t = K[a]
                for j in range(1, 2*G):
                    if G == 3: tgt = Fraction(30*j*(1 if t > 0 else -1), m)
                    elif G == 4: tgt = Fraction(20*(t//8)*j, m)
                    elif G == 8:
                        tgt = Fraction(10*(t//8)*j, m)
                    else: tgt = None
                    if tgt is not None:
                        if (Fraction(j*X5, Gm)-tgt) % 1 != 0 or (Fraction(-j*X3, Gm)-tgt) % 1 != 0: l7bad += 1
                    else:
                        z = Fraction(j*X1, Gm) % 1; z7 = Fraction(-j*X7, Gm) % 1
                        tg = (Fraction(j, 2)+Fraction(15*j*(1 if t > 0 else -1), 2*m)) % 1
                        if z != tg or z7 != tg: l7bad += 1
                for X in (X1, X3, X5, X7):
                    if X % M == 0: l7bad += 1
    print("Lemma 6: %d (G,M) classes, %d mismatches vs brute force; M|x, gcd or G∤xyz failures %d" % (n, bad, prod_bad))
    print("Lemma 7: %d pairs a+c=m, failures %d" % (l7n, l7bad))
elif part == 'lemA':
    # bounds of Lemma A and the h_G <-> |eta| translation
    for G, hG, lam, mod, etamax, jmax, tmax, cub in ((8, 496, 2, 8, 61, 15, 3, 2), (4, 240, 2, 2, 29, 7, 4, 2), (3, 360, 3, 1, 39, 5, 1, 1), (9, 702, 3, 3, 25, 17, 1, 1)):
        print("G=%d: d_j<h_G <=> |eta| <= %s (claimed %d)" % (G, {8: (hG-1)//8, 4: (hG-1)//8, 3: (hG-1)//9, 9: (hG-1)//27}[G], etamax))
    print("G8 bound", (61+2*15*3)**3+27*15**3*27, "G4", (29+2*7*4)**3+27*7**3*16*4, "G3", (39+10)**3+27*5**3, "G9", 8*(25+17)**3+27*17**3)
    # cube check on t_a^2 t_c
    for ts in ((1, -1, 3, -3), (1, -1, 2, -2, 3, -3, 4, -4)):
        ok = all((round(abs(ta*ta*tc)**(1/3))**3 == abs(ta*ta*tc)) == (abs(tc) == abs(ta)) for ta in ts for tc in ts)
        print("cube iff |t_c|=|t_a| over", ts, ok)
    # Lemma A on real classes: min d_j over generic pairs for some primes above the bounds
    bounds = {3: 121024, 8: 5903326, 9: 725355, 4: 1206829}
    hG = {3: 360, 8: 496, 9: 702, 4: 240}
    random.seed(3)
    for G in (3, 8, 9, 4):
        mind = 10**18; npairs = 0; np_ = 0
        M = bounds[G]
        while np_ < 6:
            M += random.randint(1, 4000)
            if not isprime(M): continue
            np_ += 1
            m = G*M; K = sorted(klass(G, M))
            for a in K:
                for c in K:
                    if a == c or a+c == m: continue
                    npairs += 1
                    for X in (3*a*c*c-2*c**3, 3*a*a*c-2*a**3):
                        for j in range(1, 2*G):
                            r = (j*X) % (G*m); mind = min(mind, r, G*m-r)
        print("Lemma A G=%d: %d primes above bound, %d generic pairs, least d_j(X1,X7) = %d (h_G=%d)" % (G, np_, npairs, mind, hG[G]))
elif part == 'corA':
    th = 0.07
    for G, hG, M in ((3, 360, 400000), (8, 496, 5903327), (9, 702, 725357), (4, 240, 1206833)):
        m = G*M; b = m+1
        cG = G*m/(th*m-5)
        RA = (G-0.5+4*G/b)*(cG/hG)**2
        E = 8*math.sqrt(m/G)*(m+1)/((th*m-4)*((m+1)/5-th*m-4))
        eps = 3*PI**2/(4*b**3)
        # Lemma 5(c) check numerically
        lhs = sum(2*F(j*M/b) for j in range(1, 2*G))
        print("CorA G=%d M=%d: R_A=%.4f E=%.4f sum=%.4f ; 5(c): %.6f <= %.6f" % (G, M, RA, E, RA+E+eps, lhs, G-0.5+4*G/b))
elif part == 'L8':
    # own sup bound: cells in y; on each cell bound each sinc^2(j x) by its exact max over the x-interval
    ROOTS = []
    for k in range(1, 200):
        lo_u, hi_u = k*PI, k*PI+PI/2-1e-12
        for _ in range(80):
            mid = (lo_u+hi_u)/2
            if math.tan(mid)-mid > 0: hi_u = mid
            else: lo_u = mid
        ROOTS.append(lo_u/PI)
    import bisect
    def sinc2max(lo, hi):
        if lo <= 0 <= hi: return 1.0
        best = max(sinc(lo)**2, sinc(hi)**2)
        i = bisect.bisect_left(ROOTS, lo)
        while i < len(ROOTS) and ROOTS[i] <= hi:
            best = max(best, sinc(ROOTS[i])**2); i += 1
        assert hi < ROOTS[-1]
        return best
    rows = [(3, 30, 0.07, 1101000), (8, 30, 0.07, 447000), (9, 15, 0.0885, 949000),
            (4, 20, 0.07, 1922000), (4, 40, 0.07, 976000), (4, 60, 0.07, 802000), (4, 80, 0.07, 811000)]
    ncell = int(sys.argv[3])
    for G, C, th, m0 in rows:
        ymax = 0.1+0.5/m0
        def Ebar(y):
            return 8*math.sqrt(m0/G)*(m0+1)/((y*m0-4)*((m0+1)/5-y*m0-4))
        worst = 0; wy = None
        eps = 3*PI**2/(4*(m0+1)**3)
        for i in range(ncell):
            y1 = th+(ymax-th)*i/ncell; y2 = th+(ymax-th)*(i+1)/ncell
            xlo = C*(y1/2-2/m0); xhi = C*y2/2
            if G != 9:
                res = 0
                for j in range(1, 2*G):
                    z = j*C/m0; kap = (PI*z/math.sin(PI*z))**2
                    res += 2*(F(j/G)+1/m0)*kap*sinc2max(j*xlo, j*xhi)
            else:
                res = 0
                for i2 in range(1, 9):
                    z = i2*C/m0; kap = (PI*z/math.sin(PI*z))**2
                    res += 2*(F(2*i2/9)+1/m0)*kap*sinc2max(i2*xlo, i2*xhi)
                T1min = (y1*m0-4)/2
                res += sum(2*(F(j/9)+1/m0) for j in range(1, 18, 2))/(T1min*math.sin(0.49*PI))**2
            tot = res+max(Ebar(y1), Ebar(y2))+eps
            if tot > worst: worst = tot; wy = y1
        print("L8 G=%d C=%d theta=%.4f m0=%d: sup bound %.6f at y=%.4f (%d cells)" % (G, C, th, m0, worst, wy, ncell))
