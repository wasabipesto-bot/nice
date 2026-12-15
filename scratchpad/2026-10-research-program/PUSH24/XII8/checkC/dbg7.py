import sys, math
from fractions import Fraction
sys.path.insert(0, sys.argv[1])
from cls import isprime, klass
from collections import Counter
cnt = Counter()
for G in (3, 8, 9, 4):
    for M in [p for p in range(5, 260) if isprime(p)]:
        m = G*M; K = klass(G, M); Gm = G*m
        for a in sorted(K):
            c = m-a
            if c not in K or K[c] != -K[a]: cnt[('notin', G, M)] += 1; continue
            X1 = 3*a*c*c-2*c**3; X5 = a**3+3*a*c*c-6*a*a*c; X7 = 3*a*a*c-2*a**3; X3 = c**3-6*a*c*c+3*a*a*c
            ex = (5*a**3, 4*m-5*a**3 if G == 8 else -5*a**3, 10*a**3, -10*a**3)
            for nm, X, E in zip(('X1','X7','X5','X3'), (X1, X7, X5, X3), ex):
                if (X-E) % Gm: cnt[('cong', G, nm)] += 1
            t = K[a]
            for j in range(1, 2*G):
                if G == 9:
                    z = Fraction(j*X1, Gm) % 1; z7 = Fraction(-j*X7, Gm) % 1
                    tg = (Fraction(j, 2)+Fraction(15*j*(1 if t > 0 else -1), 2*m)) % 1
                    if z != tg: cnt[('ph9', 'X1')] += 1
                    if z7 != tg: cnt[('ph9', 'X7')] += 1
                    continue
                tgt = {3: Fraction(30*j*(1 if t > 0 else -1), m), 4: Fraction(20*(t//8)*j, m), 8: Fraction(10*(t//8)*j, m)}[G]
                if (Fraction(j*X5, Gm)-tgt) % 1: cnt[('ph', G, 'X5', M if M < 8 else 'big')] += 1
                if (Fraction(-j*X3, Gm)-tgt) % 1: cnt[('ph', G, 'X3', M if M < 8 else 'big')] += 1
            for X in (X1, X3, X5, X7):
                if X % M == 0: cnt[('MdivX', G, M)] += 1
print(cnt)
