# family3.py (W2/P1T): for b = 2q, group the even depth-3 nodes r by their depth-2 parent p and test whether each
# family F(p) is good at level 3: sum_{r in F(p)} L(r) >= 6 |F(p)|, L(r) = b - #children(r).
# Also checks Lemma 8: for every even depth-2 node P (representative in [0,b^2)) and child t,
# Pi2(child) = [s2 != floor(P^2/b^2) mod 4] and Pi3(child) = [k2 != floor(P^3/b^2) mod 4] (s2, k2 the new letters).
import sys
def run(b):
    b2, b3, b4 = b*b, b**3, b**4
    fams = 0; bad = 0; worst = None; l8bad = 0; tot_def = 0
    for P in range(0, b2, 2):
        U2 = [P*P % b, (P*P // b) % b, P**3 % b, (P**3 // b) % b]
        if len(set(U2)) != 4: continue
        cP, cpP = P*P // b2, P**3 // b2
        sumL = 0; n = 0
        for t in range(b):
            R = P + t * b2
            s2 = (R*R // b2) % b; k2 = (R**3 // b2) % b
            Pi2 = (R*R // b3) % 2; Pi3 = (R**3 // b3) % 2
            if Pi2 != (1 if (s2 - cP) % 4 else 0) or Pi3 != (1 if (k2 - cpP) % 4 else 0): l8bad += 1
            U = U2 + [s2, k2]
            if len(set(U)) != 6: continue
            ch = 0
            for t2 in range(b):
                RR = R + t2 * b3
                d2 = (RR*RR // b3) % b; d3 = (RR**3 // b3) % b
                if d2 != d3 and d2 not in U and d3 not in U: ch += 1
            sumL += b - ch; n += 1
        if n == 0: continue
        fams += 1
        ex = sumL - 6 * n
        if ex < 0:
            bad += 1; tot_def += ex
            if worst is None or ex < worst[0]: worst = (ex, P, n)
    print(f"b={b} even depth-2 families={fams} not-good families={bad} total shortfall={tot_def} worst={worst} lemma8 violations={l8bad}")
for b in map(int, sys.argv[1:]): run(b)
