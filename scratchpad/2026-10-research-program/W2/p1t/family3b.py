# family3b.py (W2/P1T): the sufficient condition of Proposition 9 for level 3, b = 2q.
# For every even depth-2 node P: o_F = number of odd letters of its children (constant), special = (3s = 1 mod q),
# n11 = surviving children with (Pi2, Pi3) = (1,1), nother = the other surviving children (t and t+q both counted).
# Condition: o_F >= 2, or (non-special and n11 <= nother), or (special, o_F = 1, 2 n11 <= 4 nother),
# or (special, o_F = 0, 6 n11 <= 4 nother).  Prints the families that fail it and the max ratio n11/(n11+nother) when o_F <= 1.
import sys
def run(b):
    q = b // 2; b2, b3 = b*b, b**3
    nf = nlow = fail = 0; worst = 0.0; wf = None
    for P in range(0, b2, 2):
        U2 = [P*P % b, (P*P // b) % b, P**3 % b, (P**3 // b) % b]
        if len(set(U2)) != 4: continue
        s = (P % b) // 2
        special = (3 * s - 1) % q == 0
        n11 = no = 0; oF = None
        for t in range(b):
            R = P + t * b2
            s2 = (R*R // b2) % b; k2 = (R**3 // b2) % b
            U = U2 + [s2, k2]
            if len(set(U)) != 6: continue
            oF = sum(x % 2 for x in U)
            Pi2 = (R*R // b3) % 2; Pi3 = (R**3 // b3) % 2
            if Pi2 == 1 and Pi3 == 1: n11 += 1
            else: no += 1
        if oF is None: continue
        nf += 1
        if oF >= 2: continue
        nlow += 1
        ok = (n11 <= no) if not special else ((2*n11 <= 4*no) if oF == 1 else (6*n11 <= 4*no))
        r = n11 / (n11 + no)
        if r > worst: worst, wf = r, (P, oF, special, n11, no)
        if not ok: fail += 1; print("FAIL", b, P, oF, special, n11, no)
    print(f"b={b} families={nf} with o_F<=1: {nlow} failing the condition: {fail} max n11/(n11+nother)={worst:.3f} at {wf}")
for b in map(int, sys.argv[1:]): run(b)
