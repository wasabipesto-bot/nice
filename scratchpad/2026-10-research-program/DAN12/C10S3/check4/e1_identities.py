# E1: padded product formula, model expansion, exact inversion (S3 Lemma 2.2) on [1,m] and sub-intervals.
# Falsified if: chi(theta) != sum_h Fhat*Z, or chi_J != sum_h FhatJ*Z, or Lemma 2.2 identity fails (> 1e-9).
import cmath, math, itertools

def e(x): return cmath.exp(2j*math.pi*x)
def phi1(t, b):
    st = math.sin(math.pi*t)
    if abs(st) < 1e-12: return sum(e(-d*t) for d in range(b))/b
    return e(-(b-1)*t/2)*math.sin(math.pi*b*t)/(b*st)
def mu(y, b): return phi1(-y, b)

def digits(N, b, w):
    out = []
    for _ in range(w):
        out.append(N % b); N //= b
    assert N == 0
    return out

def ndig(N, b):
    k = 0
    while N: N //= b; k += 1
    return k

def run(b, m1, m2, D, thetas):
    w = ndig(m2**3, b)
    I = list(range(m1+1, m2+1)); M = len(I)
    bw = b**w
    padded = sum(1 for n in I if ndig(n**3, b) < w)
    E = set(range(D)) | set(range(w-D, w)); Mid = [i for i in range(w) if i not in E]; Mp = len(Mid)
    cubes = [n**3 for n in I]
    dig = [digits(c, b, w) for c in cubes]
    s3 = [sum(d) for d in dig]; sedge = [sum(d[i] for i in E) for d in dig]
    Z = []
    for h in range(bw):
        Z.append(sum(e((h*c % bw)/bw) for c in cubes)/M)
    maxerr = 0.0
    for th in thetas:
        direct = sum(e(th*s) for s in s3)/M
        # cache phi1 at b^i alpha - th and - x_J
        tot = 0
        for h in range(bw):
            if abs(Z[h]) < 1e-15: continue
            p = 1
            for i in range(w):
                p *= phi1(((b**i*h) % bw)/bw - th, b)
            tot += p*Z[h]
        maxerr = max(maxerr, abs(tot-direct))
        for J in range(b-1):
            xJ = J/(b-1); muJ = mu(th-xJ, b)
            dJ = muJ**Mp * sum(e((th-xJ)*se)*e(J*c/(b-1)) for se, c in zip(sedge, cubes))/M
            tJ = 0
            for h in range(bw):
                if abs(Z[h]) < 1e-15: continue
                p = 1
                for i in range(w):
                    a = ((b**i*h) % bw)/bw
                    p *= phi1(a-th, b) if i in E else muJ*phi1(a-xJ, b)
                tJ += p*Z[h]
            maxerr = max(maxerr, abs(tJ-dJ))
    # Lemma 2.2 exact inversion, every s in [0, w(b-1)]
    P = w*(b-1)+1
    pts = [j/P for j in range(P)]
    chimod = []
    for th in pts:
        v = 0
        for J in range(b-1):
            xJ = J/(b-1)
            v += mu(th-xJ, b)**Mp * sum(e((th-xJ)*se)*e(J*c/(b-1)) for se, c in zip(sedge, cubes))/M
        chimod.append(v)
    # U_{M'} exact
    U = [1]
    for _ in range(Mp):
        nu = [0]*(len(U)+b-1)
        for i, x in enumerate(U):
            for d in range(b): nu[i+d] += x
        U = nu
    tot = b**Mp
    inv_err = 0.0
    for s in range(0, w*(b-1)+1):
        lhs = sum(c*e(-th*s) for c, th in zip(chimod, pts))/P
        rhs = 0
        for se, c in zip(sedge, cubes):
            if (c - s) % (b-1) == 0:
                k = s - se
                if 0 <= k < len(U): rhs += U[k]/tot
        rhs = (b-1)*rhs/M
        inv_err = max(inv_err, abs(lhs-rhs))
    # also P(s3=s) vs (b-1) nu Sum omega U: consistency of (2.1) as an identity when chi=chi_mod? just report
    print(f"b={b} I=[{m1+1},{m2}] M={M} w={w} D={D} padded={padded}/{M} expansion_err={maxerr:.2e} inversion_err={inv_err:.2e}")
    return max(maxerr, inv_err)

worst = 0
cases = [(5,0,11,1),(5,4,11,1),(5,0,17,2),(5,9,17,2),(5,0,13,1),
         (7,0,9,1),(7,3,9,1),(7,0,16,2),(7,11,16,2),
         (8,0,10,1),(8,5,10,1),(8,0,20,2),
         (9,0,11,1),(9,6,11,1)]
for b, m1, m2, D in cases:
    worst = max(worst, run(b, m1, m2, D, [0.1234, 1/(2*(b-1)), 0.377]))
print("worst", worst, "PASS" if worst < 1e-9 else "FAIL")
