# N9 referee, own toy of compareAt (part A(iv)) and the common-class kill attempt (part C). Pure Python.
# Definitions as read: dig b x i = x // b^i % b (least significant first); projectedAL keeps G low and G high
# digits exact and replaces the middle M digits by projectAJ: y -> sum_theta e(theta y) (1/V) sum_{y'<V} F(y') e(-theta y'),
# Theta = {u/q : 0 <= u < q <= H, gcd(u,q) = 1, gcd(q,b) = 1} (the port's spectrum).
# Usage: python3 toy.py A | C
import sys, math, cmath
from fractions import Fraction as Fr

TAU = 2j*math.pi
def e(x): return cmath.exp(TAU*x)

def theta_set(b, H):
    return sorted({Fr(u, q) for q in range(1, H+1) if math.gcd(q, b) == 1 for u in range(q) if math.gcd(u, q) == 1})

def dig(b, x, i): return x // b**i % b

def band(b, G, Vmin, cap):
    L2 = 2*G + 1
    while b**(L2-2*G) < Vmin: L2 += 1
    lo = math.isqrt(b**(L2-1) - 1) + 1; hi = math.isqrt(b**L2 - 1)
    def ln(x):
        k = 0
        while x: x //= b; k += 1
        return k
    cnt = {}
    for v in range(lo, hi+1): cnt[ln(v**3)] = cnt.get(ln(v**3), 0) + 1
    L3 = max(cnt, key=cnt.get)
    t = (b*(b-1)//2) % (b-1)
    n = [v for v in range(lo, hi+1) if ln(v**3) == L3 and (v*v + v**3) % (b-1) == t][:cap]
    return n, L2, L3

def part_A():
    print("A: witness f_i(d)=e(-d b^i/2^F) at every position of n^2, g=1; G=2, H=17; middle sample by direct sum over y<V")
    print(" b  F  |band|  |actual avg|  2^-(F-1)/2  |projected avg|  |gap|/|band|")
    cases = [(6,4),(10,4),(14,4),(22,4),(10,6),(8,4),(8,8),(16,10),(9,4),(13,4),(25,4)]
    sel = [int(x) for x in sys.argv[2].split(",")] if len(sys.argv) > 2 else range(len(cases))
    for b, F in [cases[k] for k in sel]:
        G, H = 2, 17
        n, L2, L3 = band(b, G, 1500, 1500)
        Th = theta_set(b, H)
        M2, M3 = L2-2*G, L3-2*G; V2, V3 = b**M2, b**M3
        ph = [Fr(-(b**i), 2**F) % 1 for i in range(L2)]
        # middle sample, direct sum
        Fmid = [e(sum(ph[G+i]*dig(b, y, i) for i in range(M2))) for y in range(V2)]
        S2 = [sum(Fmid[y]*e(-t*y) for y in range(V2))/V2 for t in Th]
        # n^3 constant-1 middle: closed-form geometric sum
        S3 = [1 if t == 0 else (1 - e(-t*V3))/(1 - e(-t))/V3 for t in Th]
        sa = sp = 0
        for v in n:
            s, c = v*v, v**3
            act = e(sum(ph[i]*dig(b, s, i) for i in range(L2)))
            low = e(sum(ph[i]*dig(b, s, i) for i in range(G)))
            high = e(sum(ph[G+M2+i]*dig(b, s, G+M2+i) for i in range(G)))
            y = s // b**G % V2; y3 = c // b**G % V3
            P2 = sum(e(t*y)*S2[k] for k, t in enumerate(Th))
            P3 = sum(e(t*y3)*S3[k] for k, t in enumerate(Th))
            sa += act; sp += low*P2*high*P3
        N = len(n)
        print(f"{b:2d} {F:2d} {N:6d}  {abs(sa)/N:.5f}      {2**(-(F-1)/2):.5f}     {abs(sp)/N:.2e}       {abs(sa-sp)/N:.5f}")

def part_C():
    # Common character chi_beta at every digit of n^2 and n^3 except a set T of n^2 positions (free masks there).
    # The gap is multilinear in the T-masks; sum over T-digit tuples of |kernel| bounds |gap| for EVERY choice
    # of masks at T (cap 1). Samples by the product formula (transformAJ).
    print("C: common beta off T (T = positions of n^2); max over beta grid of the bound on |gap|/|band|")
    print(" b  G  T              best beta  bound     b^-(G-t)/2  2^-(G+1)/2   |band|  V2")
    H = 17
    for b, G in [(10,3),(14,3),(6,4),(10,4)]:
        n, L2, L3 = band(b, G, 400, 2500)
        Th = theta_set(b, H)
        M2, M3 = L2-2*G, L3-2*G; V2, V3 = b**M2, b**M3
        N = len(n)
        betas = sorted({Fr(0), Fr(1,2), Fr(1,4), Fr(3,4), Fr(1,8), Fr(3,8), Fr(5,8), Fr(7,8), Fr(1,b-1), Fr(2,b-1),
                        Fr(1,2*(b-1)), Fr(1,b), Fr(1,2*b), Fr(-(b**G),8) % 1, Fr(-(b**G),16) % 1, Fr(1,3)})
        def atom(f, x): return sum(f(d)*e(x*d) for d in range(b))
        data = [(v*v, v**3) for v in n]
        for T in [[G-1], [G-2, G-1], [G-1, G], [G-2, G-1, G], list(range(0, G+1))]:
            best = (0, None)
            lowT = [i for i in T if i < G]
            for beta in betas:
                chi = lambda d: e(beta*d)
                S3 = [math.prod(atom(chi, -t*b**i) for i in range(M3))/V3 for t in Th]
                restmid = [1]
                if G in T:
                    rest = math.prod  # placeholder
                    Srest = [math.prod(atom(chi, -t*b**i) for i in range(1, M2)) for t in Th]
                    S2d = [[e(-t*d)*Srest[k]/V2 for k, t in enumerate(Th)] for d in range(b)]
                else:
                    S2 = [math.prod(atom(chi, -t*b**i) for i in range(M2))/V2 for t in Th]
                K = {}
                for s, c in data:
                    y = s // b**G % V2; y3 = c // b**G % V3
                    ey = [e(t*y) for t in Th]
                    P3 = sum(ey3*S3[k] for k, ey3 in enumerate(e(t*y3) for t in Th))
                    L3w = e(beta*(sum(dig(b, c, i) for i in range(G)) + sum(dig(b, c, i) for i in range(G+M3, L3))))
                    A3 = e(beta*sum(dig(b, c, i) for i in range(L3)))
                    lowp = e(beta*sum(dig(b, s, i) for i in range(G) if i not in T))
                    highp = e(beta*sum(dig(b, s, i) for i in range(G+M2, L2)))
                    A2 = e(beta*sum(dig(b, s, i) for i in range(L2) if i not in T))
                    key = tuple(dig(b, s, i) for i in lowT)
                    if G in T:
                        dG = dig(b, s, G)
                        for d in range(b):
                            P2 = sum(ey[k]*S2d[d][k] for k in range(len(Th)))
                            kv = (A2*A3 if d == dG else 0) - lowp*P2*highp*L3w*P3
                            K[key+(d,)] = K.get(key+(d,), 0) + kv
                    else:
                        P2 = sum(ey[k]*S2[k] for k in range(len(Th)))
                        K[key] = K.get(key, 0) + A2*A3 - lowp*P2*highp*L3w*P3
                tot = sum(abs(z) for z in K.values())/N
                if tot > best[0]: best = (tot, beta)
            t = len(lowT)
            print(f"{b:2d} {G}  {str(T):13s}  {str(best[1]):8s}  {best[0]:.5f}   {b**(-(G-t)/2):.5f}     "
                  f"{2**(-(G+1)/2):.5f}   {N:5d}  {V2}")
        sys.stdout.flush()

if __name__ == "__main__":
    {"A": part_A, "C": part_C}[sys.argv[1]]()
