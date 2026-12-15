# referee B, XII14: exact tests of Lemma W, Corollary W, and the cube-digit formula.
# Usage: python3 -I wtest.py MODE args...
import sys, math

def isprime(n):
    if n < 2: return False
    for p in (2,3,5,7,11,13,17,19,23,29,31,37):
        if n % p == 0: return n == p
    d, s = n-1, 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2,3,5,7,11,13,17,19,23,29,31,37):
        x = pow(a, d, n)
        if x in (1, n-1): continue
        for _ in range(s-1):
            x = x*x % n
            if x == n-1: break
        else: return False
    return True

def Dk(x, m, k):
    # cube digit at position k: floor(b*{F(k)/m}), F(k)/m = X(C(k,2) m^2 + k m + 1)/m^3, exact integers
    X = x**3; M3 = m**3
    N = (X * ((k*(k-1)//2)*m*m + k*m + 1)) % M3
    return ((m+1)*N) // M3

def cent(a, m):
    a %= m
    return a - m if a > m//2 else a

def ends_def(x, m):
    """J, K from the definitions of [C12] (as written in XII12 §0), big integers."""
    b = m+1; L = -(-b//5)
    T = L + 2
    # low b-adic digits: x^2/m^2 = x^2 sum (i+1) b^i ; -x^3/m^3 = x^3 sum C(i+2,2) b^i
    B = b**T
    s2 = (x*x * sum((i+1)*b**i for i in range(T))) % B
    s3 = (x**3 * sum(((i+2)*(i+1)//2)*b**i for i in range(T))) % B
    sd = []; cd = []
    for i in range(T):
        sd.append(s2 % b); s2 //= b
        cd.append(s3 % b); s3 //= b
    seen = set(); J = L-1
    for j in range(L-1):
        a, c = sd[j], cd[j]
        if a == c or a in seen or c in seen:
            J = j; break
        seen.add(a); seen.add(c)
    # high digits: S_i = digit i+1 after the point
    S = [(x*x*b**(i+1)//(m*m)) % b for i in range(L+2)]
    C = [(x**3*b**(i+1)//(m**3)) % b for i in range(L+2)]
    z2 = 0
    while S[z2] == 0: z2 += 1
    z3 = 0
    while C[z3] == 0: z3 += 1
    K = 7
    for u in range(8, L):
        vals = S[z2:u-3] + C[z3:u-4]
        if len(set(vals)) == len(vals): K = u
        else: break
    return J, K, sd, cd, C, z3

def mode_formula(args):
    # check D(k) against the digits from the definitions
    bad = 0; n = 0
    for m in (int(a) for a in args):
        for x in range(1, m, max(1, m//37)):
            J, K, sd, cd, C, z3 = ends_def(x, m)
            for j in range(len(cd)):
                n += 1
                if cd[j] != Dk(x, m, -j-1): bad += 1
            for i in range(len(C)):
                n += 1
                if C[i] != Dk(x, m, i): bad += 1
    print("formula: digits", n, "mismatches", bad)

def longest_distinct_run(seq):
    last = {}; start = 0; best = 0
    for i, v in enumerate(seq):
        if v in last and last[v] >= start: start = last[v]+1
        last[v] = i
        best = max(best, i-start+1)
    return best

def mode_wall(args):
    # every x, every q <= Q, tau = centred residue of qX mod m, hypotheses of Lemma W (or a violated variant)
    d = int(args[0]); P = int(args[1]); Q = int(args[2]); viol = len(args) > 3 and args[3] == 'viol'
    assert isprime(P) and P % 2 == 1
    m = d*P; b = m+1
    ncls = npts = first = second = neither = runfail = 0; worst = 0.0; maxratio = 0.0
    for x in range(1, m):
        X = x**3
        for q in range(1, Q+1):
            tau = cent(q*X, m)
            if tau == 0: continue
            hyp = q*d >= 4 and 6*abs(tau)*q*d*d <= m
            if viol:
                # violated: either qd<4 with the size condition, or size condition just violated
                if hyp or not (6*abs(tau)*q*d*d <= 4*m) : continue
            elif not hyp: continue
            ncls += 1
            maxratio = max(maxratio, 6*abs(tau)*q*d*d/m)
            zeta = (q*X - tau)//m
            assert q*X == zeta*m + tau
            # wall points in [-2P, 2P]: P | tau(2k+2qd-1)+2zeta
            inv = pow(2*tau, -1, P)
            k0 = ((-2*zeta - tau*(2*q*d-1)) * inv) % P
            for k1 in range(k0-2*P, 2*P+1, P):
                assert (tau*(2*k1+2*q*d-1)+2*zeta) % P == 0
                npts += 1
                c1 = Dk(x,m,k1) == Dk(x,m,k1+2*q*d)
                c2 = Dk(x,m,k1-q*d) == Dk(x,m,k1+3*q*d)
                if c1: first += 1
                elif c2: second += 1
                else: neither += 1
            if not viol:
                # window claim: no P+4qd consecutive pairwise distinct, on k in [-3P-8qd, 3P+8qd]
                lo = -3*P-8*q*d; seq = [Dk(x,m,k) for k in range(lo, 3*P+8*q*d)]
                r = longest_distinct_run(seq)
                worst = max(worst, r/(P+4*q*d-1))
                if r > P+4*q*d-1: runfail += 1
    print(f"wall d={d} P={P} Q={Q} viol={viol}: classes {ncls} wallpts {npts} first {first} second-only {second} "
          f"neither {neither}; window failures {runfail}; max run/(P+4qd-1) {worst:.4f}; max 6|tau|qd^2/m {maxratio:.4f}")

def mode_ends(args):
    # Corollary W against exact J, K: every x of the base, every admissible (q, tau), q <= Q
    d = int(args[0]); P = int(args[1]); Q = int(args[2])
    m = d*P; nchk = 0; viol = 0; best = (0, None)
    for x in range(1, m):
        X = x**3; adm = []
        for q in range(1, Q+1):
            tau = cent(q*X, m)
            if tau and q*d >= 4 and 6*abs(tau)*q*d*d <= m: adm.append((q, tau))
        if not adm: continue
        J, K = ends_def(x, m)[:2]
        for q, tau in adm:
            nchk += 1
            if J > P+4*q*d-1 or K > P+4*q*d+5: viol += 1; print("VIOLATION", d, P, x, q, tau, J, K)
            r = max(J/(P+4*q*d-1), K/(P+4*q*d+5))
            if r > best[0]: best = (r, (x, q, tau, J, K))
    print(f"ends d={d} P={P}: checks {nchk} violations {viol} best ratio {best}")

if __name__ == '__main__':
    {'formula': mode_formula, 'wall': mode_wall, 'ends': mode_ends}[sys.argv[1]](sys.argv[2:])
