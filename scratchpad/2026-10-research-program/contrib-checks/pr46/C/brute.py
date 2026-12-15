# Referee C, PR 46: exact J(x), K(x) from the [C12] definitions (XII2 §0) by plain long division
# and b-adic division of rationals; no closed forms.  usage: brute.py e [xlist]
import sys

def low_digits(a, q, b, n):
    # b-adic digits of the rational a/q (gcd(q,b)=1), lowest first
    inv = pow(q, -1, b); out = []
    for _ in range(n):
        d = (a * inv) % b
        out.append(d); a = (a - d * q) // b
    return out

def frac_digits(a, q, b, n):
    # digits 1..n after the point of a/q, 0 <= a < q
    out = []; r = a % q
    for _ in range(n):
        r *= b; out.append(r // q); r %= q
    return out

def ends(x, m):
    b = m + 1; L = -(-b // 5)
    sl = low_digits(x * x, m * m, b, L)
    cl = low_digits(-x ** 3, m ** 3, b, L)
    J = 0
    seen = set()
    for v in range(1, L):
        a, c = sl[v - 1], cl[v - 1]
        if a in seen or c in seen or a == c: break
        seen.add(a); seen.add(c); J = v
    sh = frac_digits(x * x, m * m, b, L + 2)   # sh[i] = digit i+1
    ch = frac_digits(x ** 3, m ** 3, b, L + 2)
    z2 = 0
    while sh[z2] == 0: z2 += 1
    z3 = 0
    while ch[z3] == 0: z3 += 1
    K = 7
    for u in range(8, L):
        ds = sh[z2:u - 3]          # digits z2+1 .. u-3
        dc = ch[z3:u - 4]          # digits z3+1 .. u-4
        allv = ds + dc
        if len(set(allv)) == len(allv): K = u
        else: break
    return J, K

if __name__ == '__main__':
    e = int(sys.argv[1]); m = 1 << e; E = -(-m // 10)
    xs = range(1, m) if len(sys.argv) < 3 else [int(t) for t in sys.argv[2].split(',')]
    mj = mk = 0
    for x in xs:
        J, K = ends(x, m)
        mj = max(mj, J); mk = max(mk, K)
        if J >= E: print('LONG end=low x=%d J=%d' % (x, J))
        if K >= E: print('LONG end=high x=%d K=%d' % (x, K))
        if len(sys.argv) >= 3: print('x=%d J=%d K=%d' % (x, J, K))
    print('e=%d m=%d E=%d maxJ=%d maxK=%d' % (e, m, E, mj, mk))
