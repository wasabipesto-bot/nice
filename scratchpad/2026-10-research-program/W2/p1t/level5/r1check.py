# r1check.py (W2/P1T level 5): author's data check of the referee's two-cap argument (REFEREE-P1T5.md 3) at level i = 5.
# Only parents whose r0 = 2s has ord_q(3s) = d with d | i - 2 (the failing types) are enumerated (r0 restricted at depth
# 1). For each family in the classes with o = i - 1, i, i + 1: Phi = sum over surviving tau of (Lb - 2i); check
# o = i: Phi >= 0; o = i -+ 1: Phi >= 2N + 2 max(0, N - 2A + m) - 4m minimised over 0 <= m <= min(A, N) (the two-cap
# bound) and, when N >= A, Phi >= 4N - 6A; report counts and the least margin Phi - (q - 4E - 3) when N >= A.
import sys
from fractions import Fraction as Fr
sys.path.insert(0, '.')
from oddtable import Lb
def ordmod(a, q):
    a %= q
    if a == 0: return None
    k, x = 1, a
    while x != 1: x = x * a % q; k += 1
    return k
def letters(r, b, d): return [(r*r // b**j) % b for j in range(d)] + [(r**3 // b**j) % b for j in range(d)]
def run(b, i=5):
    q = b // 2; D = i - 1; mod = 2**((i - 1) // 2); A = Fr(q + 1, 2)
    fail_d = [d for d in range(2, i) if (i - 2) % d == 0]
    r0s = [r for r in range(0, b, 2) if (r*r) % b != (r**3) % b and ordmod(3 * (r // 2), q) in fail_d]
    nodes = r0s[:]
    for d in range(1, D):
        new = []
        for r in nodes:
            U = letters(r, b, d)
            for t in range(b):
                R = r + t * b**d
                d2 = (R*R // b**d) % b; d3 = (R**3 // b**d) % b
                if d2 != d3 and d2 not in U and d3 not in U: new.append(R)
        nodes = new
    fams = viol = 0; least = None
    for P in nodes:
        if P % mod: continue
        W = letters(P, b, D); w = sum(x % 2 for x in W[1:D] + W[D+1:])
        x, y = (P*P // b**D) % 2, (P**3 // b**D) % 2
        o = w + x + y
        if o not in (i - 1, i, i + 1): continue
        typ = ordmod(3 * ((P % b) // 2), q)
        Phi = 0; N = 0
        for tau in range(q):
            R = P + tau * b**D
            U = letters(R, b, i)
            if len(set(U)) != 2*i: continue
            N += 1
            p2, p3 = (R*R // b**i) % 2, (R**3 // b**i) % 2
            pat = 'mix' if p2 != p3 else ('00' if p2 == 0 else '11')
            Phi += Lb(i, o, pat, typ) - 2*i
        fams += 1
        if o == i:
            if Phi < 0: viol += 1
            continue
        mmax = min(A, N)
        cands = [Fr(0), mmax, max(Fr(0), min(mmax, 2*A - N))]
        bound = min(2*N + 2*max(Fr(0), N - 2*A + m) - 4*m for m in cands)
        if Phi < bound: viol += 1
        if N >= A:
            if Phi < 4*N - 6*A: viol += 1
            ev = 2*D - w
            E = (ev if x == 0 else w) + (ev if y == 0 else w) + (1 if x == y else 0)
            mg = Phi - (q - 4*E - 3)
            if least is None or mg < least: least = mg
    print(f"b={b} q={q} i={i}: failing-type r0 {r0s}; families with o in (i-1, i, i+1): {fams}; violations {viol}; least Phi - (q - 4E - 3) = {least}")
    sys.stdout.flush()
for b in map(int, sys.argv[1:]): run(b)
