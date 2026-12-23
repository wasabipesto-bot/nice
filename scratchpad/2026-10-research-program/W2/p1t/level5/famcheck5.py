# famcheck5.py (W2/P1T level 5): every inequality of the proof of Theorem F on data, odd level i, b = 2q.
# Parents: even nodes p at depth i-1 with p = 0 mod 2^((i-1)/2) (the set Y_{i-1}); members: their surviving children
# (depth i), grouped by tau = t mod q. Checks per parent: members t, t+q have equal letters and parities; Lb <= L at
# every member; N >= q - E; #{Pi2 = a}, #{Pi3 = a} <= (q+1)/2; Phi >= F (oddtable.F); theta(p) = p + 2^((i-1)/2) q^(i-1)
# is a node with the same letters, opposite Pi2, same Pi3. Also n_{0y} = n_{1y} per (r0, w), and the total
# sum (Lb - 2i) over members >= 0.
import sys
from fractions import Fraction as Fr
sys.path.insert(0, '.')
from oddtable import Lb, F
def ordmod(a, q):
    a %= q
    if a == 0: return None
    k, x = 1, a
    while x != 1: x = x * a % q; k += 1
    return k
def letters(r, b, d): return [(r*r // b**j) % b for j in range(d)] + [(r**3 // b**j) % b for j in range(d)]
def typ_of(s, q, i):
    o = ordmod(3 * s, q)
    if o == 1: return 'special'
    return o if o < 2*i else 'plain'
def run(b, i):
    q = b // 2; D = i - 1; half = (i - 1) // 2; mod = 2**half
    nodes = [r for r in range(b) if (r*r) % b != (r**3) % b]
    for d in range(1, D):
        new = []
        for r in nodes:
            U = letters(r, b, d)
            for t in range(b):
                R = r + t * b**d
                d2 = (R*R // b**d) % b; d3 = (R**3 // b**d) % b
                if d2 != d3 and d2 not in U and d3 not in U: new.append(R)
        nodes = new
    parents = [p for p in nodes if p % mod == 0]
    pset = set(parents)
    viol = []; cnt = {}; total = 0
    h = mod * q**D
    for P in parents:
        W = letters(P, b, D); w = sum(x % 2 for x in W[1:D] + W[D+1:])
        x, y = (P*P // b**D) % 2, (P**3 // b**D) % 2
        typ = typ_of((P % b) // 2, q, i)
        cnt[(P % b, w, x, y)] = cnt.get((P % b, w, x, y), 0) + 1
        th = (P + h) % b**D
        if th not in pset or letters(th, b, D) != W or (th*th // b**D) % 2 == x or (th**3 // b**D) % 2 != y:
            viol.append(('theta', P))
        Phi = 0; N = 0; c2 = [0, 0]; c3 = [0, 0]
        for tau in range(q):
            info = []
            for t in (tau, tau + q):
                R = P + t * b**D
                U = letters(R, b, i)
                info.append((U, (R*R // b**i) % 2, (R**3 // b**i) % 2, R))
            if info[0][:3] != info[1][:3]: viol.append(('step1', P, tau))
            U, p2, p3, R = info[0]
            if len(set(U)) != 2*i: continue
            N += 1; c2[p2] += 1; c3[p3] += 1
            o = sum(v % 2 for v in U)
            pat = 'mix' if p2 != p3 else ('00' if p2 == 0 else '11')
            lb = Lb(i, o, pat, typ)
            kids = 0
            for t2 in range(b):
                RR = R + t2 * b**i
                d2 = (RR*RR // b**i) % b; d3 = (RR**3 // b**i) % b
                if d2 != d3 and d2 not in U and d3 not in U: kids += 1
            if b - kids < min(lb, b): viol.append(('Lb', R, b - kids, lb))
            Phi += lb - 2*i
        ev = 2*D - w
        E = (ev if x == 0 else w) + (ev if y == 0 else w) + (1 if (x == y and typ != 'special') else 0)
        if N < q - E and not (typ == 'special' and x == y and N == 0): viol.append(('N', P, N, q - E))
        if max(c2 + c3) > (q + 1) // 2: viol.append(('cap', P))
        if N > 0 and Phi < F(i, typ, w, x, y, q): viol.append(('F', P, Phi, float(F(i, typ, w, x, y, q))))
        total += Phi
    for (r0, w, x, y), n in cnt.items():
        if x == 0 and cnt.get((r0, w, 1, y), 0) != n: viol.append(('n', r0, w, y))
    print(f"b={b} i={i}: parents {len(parents)}; violations {len(viol)} {viol[:4]}; sum over members of (Lb-2i) = {total}")
for a in sys.argv[1:]:
    b, i = map(int, a.split(':')); run(b, i)
