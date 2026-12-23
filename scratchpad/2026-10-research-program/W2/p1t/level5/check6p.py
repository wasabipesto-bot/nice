# check6p.py (W2/P1T level 5): Lemma 6' on data. For b = 2q and every even node r at depth D with Pi2 = Pi3 and
# u = |U cap E_Pi| >= 1: L >= 2(u+1) unless ord_q(3s) divides u - 1 (s = r0/2; ord 1 = special, where the claim is
# L >= 2(u+1) for every u >= 1 not covered by C = all). Nodes are enumerated depth by depth (DFS), digits by direct
# big-integer arithmetic.
import sys
def ordmod(a, q):
    a %= q; k, x = 1, a
    while x != 1: x = x * a % q; k += 1
    return k
def run(b, D):
    q = b // 2; viol = 0; tested = 0; exc = 0
    stack = [(r, 1) for r in range(b) if (r*r) % b != (r**3) % b]
    while stack:
        r, d = stack.pop()
        M = b ** (d + 1)
        U = [(r*r // b**j) % b for j in range(d)] + [(r**3 // b**j) % b for j in range(d)]
        kids = []
        for t in range(b):
            R = r + t * b**d
            d2 = (R*R // b**d) % b; d3 = (R**3 // b**d) % b
            if d2 != d3 and d2 not in U and d3 not in U: kids.append(R)
        if d == D and r % 2 == 0:
            P2, P3 = (r*r // b**d) % 2, (r**3 // b**d) % 2
            if P2 == P3:
                u = sum(1 for x in U if x % 2 == P2)
                L = b - len(kids)
                s = (r % b) // 2
                o = ordmod(3 * s, q)
                if u >= 1 and L < b:
                    tested += 1
                    if L < 2 * (u + 1):
                        if o != 1 and (u - 1) % o == 0: exc += 1
                        else: viol += 1
        if d < D: stack.extend((R, d + 1) for R in kids)
    print(f"b={b} depth {D}: even nodes with Pi2=Pi3, u>=1, L<b tested: {tested}; L<2(u+1) at exceptional order: {exc}; violations: {viol}")
for a in sys.argv[1:]:
    b, D = map(int, a.split(':')); run(b, D)
