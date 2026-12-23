# Q13 (EX/BRIEF-3.md): exact small-base computations for EX/Q-CORNERS.md.
# Pure Python (no numpy on ivory). Small analogue of the report's setting, as in Q11 §7:
#   b, L, D; mu = L-D-3; l3 = 2L+4D; l2 = L+4D; M3 = b^(l3-mu); M2 = b^(l2-mu); q = b^mu; R = S = b^D;
#   J = [b^(L-1), b^L); corners h = (0, r, u, r+u), u = s*q; 1 <= r < R, 1 <= |s| < S; Fejer weights.
# Functions: phi[j] (cube window positions mu..l3-1), psi[j] (square window positions mu..l2-1), lists of values.
# f(n) = G(window of n^2) * F(window of n^3).
#
# Quantities:
#   avgB(f)     = Omega^-1 sum_{r>=1, s!=0} w_r w_s N0^-1 sum_{n in J(r,s)} f(n) f~(n+r) f~(n+u) f(n+r+u)
#   Qsym(F)     = sum_{|r|<R,|s|<S} w_r w_s sum_n F(n) F~(n+r) F~(n+u) F(n+r+u)   (F = f 1_J)
#   Qschatten   = (RS)^-1 sum_m ||G_m G_m^*||_F^2,  G_m(i,j) = F(m+i+jq)
#   Qsos1       = sum_r w_r S^-1 sum_t |sum_{j<S} Z_r(t+jq)|^2  pieces (identity (SOS1))
#   avgDsh      = E_t avgB(f_t), f_t(n) uses (n^3 + t b^(mu+w)) for the cube window      (constant block shift)
#   avgDB       = Q11's block translate: corners Y0(n) + t b^(mu+w) + E_c(n), Y0 = n^3 with block digits zeroed
import sys, random, cmath, math
from fractions import Fraction

def setup(b, L, D):
    P = {}
    P['b'], P['L'], P['D'] = b, L, D
    mu = L - D - 3; assert mu >= 0
    P['mu'] = mu; P['l3'] = 2*L + 4*D; P['l2'] = L + 4*D
    P['M3'] = b**(P['l3'] - mu); P['M2'] = b**(P['l2'] - mu)
    P['q'] = b**mu; P['R'] = P['S'] = b**D
    P['J0'] = b**(L-1); P['J1'] = b**L; P['N0'] = P['J1'] - P['J0']
    return P

def digits(x, b, k):
    out = []
    for _ in range(k):
        out.append(x % b); x //= b
    return out

def winval(P, F_or_G, tabs, x, npos):
    b = P['b']; v = 1
    for i in range(npos):
        v *= tabs[i][x % b]; x //= b
    return v

def farray(P, phi, psi, shift=0):
    """f(n) for n in J with cube translated by `shift` (an integer added to n^3). Index n - J0."""
    b, mu = P['b'], P['mu']; q = P['q']
    n3pos = P['l3'] - mu; n2pos = P['l2'] - mu
    arr = []
    for n in range(P['J0'], P['J1']):
        x3 = ((n**3 + shift) // q) % P['M3']
        x2 = ((n**2) // q) % P['M2']
        arr.append(winval(P, None, phi, x3, n3pos) * winval(P, None, psi, x2, n2pos))
    return arr

def conj(z):
    return z.conjugate() if isinstance(z, complex) else z

def Fget(P, arr, n):
    i = n - P['J0']
    return arr[i] if 0 <= i < P['N0'] else 0

def weights(P):
    R, S = P['R'], P['S']
    wr = {r: Fraction(R - abs(r), R) for r in range(-R+1, R)}
    ws = {s: Fraction(S - abs(s), S) for s in range(-S+1, S)}
    return wr, ws

def boxU(P, arr, r, s):
    """U(r,s) = sum_n F(n) F~(n+r) F~(n+u) F(n+r+u), F = f 1_J (exact if values are ints)."""
    u = s * P['q']; tot = 0
    for n in range(P['J0'], P['J1']):
        a = Fget(P, arr, n+r)
        if a == 0: continue
        c = Fget(P, arr, n+u)
        if c == 0: continue
        d = Fget(P, arr, n+r+u)
        if d == 0: continue
        tot += arr[n - P['J0']] * conj(a) * conj(c) * d
    return tot

def avgB(P, arr, exact=False):
    wr, ws = weights(P); R, S = P['R'], P['S']
    num = 0; Om = 0
    for r in range(1, R):
        for s in list(range(1, S)) + list(range(-S+1, 0)):
            w = wr[r] * ws[s]
            U = boxU(P, arr, r, s)
            num += (w * U) if exact else float(w) * U
            Om += w
    return num / (Om * P['N0']) if exact else num / (float(Om) * P['N0'])

def Qsym(P, arr):
    wr, ws = weights(P); R, S = P['R'], P['S']; tot = 0
    for r in range(-R+1, R):
        for s in range(-S+1, S):
            tot += float(wr[r] * ws[s]) * boxU(P, arr, r, s)
    return tot

def Qschatten(P, arr, want_theta=False):
    R, S, q = P['R'], P['S'], P['q']
    tot = 0.0; thetas = []
    for m in range(P['J0'] - (R-1) - (S-1)*q, P['J1']):
        G = [[Fget(P, arr, m+i+j*q) for j in range(S)] for i in range(R)]
        GG = [[sum(G[i][j]*conj(G[k][j]) for j in range(S)) for k in range(R)] for i in range(R)]
        tot += sum(abs(GG[i][k])**2 for i in range(R) for k in range(R))
        if want_theta:
            hs = sum(abs(G[i][j])**2 for i in range(R) for j in range(S))
            if hs == 0: continue
            # top eigenvalue of GG* by power iteration
            v = [1.0 + 0.1*i for i in range(R)]
            lam = 0.0
            for _ in range(200):
                w = [sum(GG[i][k]*v[k] for k in range(R)) for i in range(R)]
                nr = math.sqrt(sum(abs(x)**2 for x in w))
                if nr == 0: break
                v = [x/nr for x in w]; lam = nr
            thetas.append((hs, lam / (R*S)))
    return (tot / (R*S), thetas) if want_theta else tot / (R*S)

def Qsos1(P, arr):
    wr, ws = weights(P); R, S, q = P['R'], P['S'], P['q']
    tot = 0.0
    for r in range(1, R):
        Z = lambda n: Fget(P, arr, n+r) * conj(Fget(P, arr, n))
        acc = 0.0
        for t in range(P['J0'] - (S-1)*q, P['J1']):
            acc += abs(sum(Z(t + j*q) for j in range(S)))**2
        tot += float(wr[r]) * acc / S
    return tot  # = sum_{r>=1} w_r B_r

def diag(P):
    wr, ws = weights(P); R, S, q = P['R'], P['S'], P['q']; N0 = P['N0']
    d = N0
    d += sum(float(ws[s]) * max(0, N0 - abs(s)*q) for s in range(-S+1, S) if s != 0)
    d += sum(float(wr[r]) * max(0, N0 - abs(r)) for r in range(-R+1, R) if r != 0)
    return d

def omega(P):
    return (P['R']-1) * (P['S']-1) / 2.0

def avgDsh(P, phi, psi, w, h, exact=False):
    H = P['b']**h; sh = P['b']**(P['mu'] + w)
    acc = 0
    for t in range(H):
        acc += avgB(P, farray(P, phi, psi, t*sh), exact)
    return acc / H

def avgDB(P, phi, psi, w, h):
    """Q11's block translate D^B: corner c = Y0(n) + t*b^(mu+w) + E_c(n)."""
    b, mu, q = P['b'], P['mu'], P['q']; H = b**h; pw = b**(mu + w)
    wr, ws = weights(P); R, S = P['R'], P['S']
    n3pos = P['l3'] - mu; n2pos = P['l2'] - mu
    F = lambda x: winval(P, None, phi, (x // q) % P['M3'], n3pos)
    G = lambda m: winval(P, None, psi, ((m*m) // q) % P['M2'], n2pos)
    num = 0.0; Om = 0.0
    for r in range(1, R):
        for s in list(range(1, S)) + list(range(-S+1, 0)):
            u = s*q; hc = (0, r, u, r+u); wgt = float(wr[r]*ws[s])
            tot = 0
            for n in range(P['J0'], P['J1']):
                if not all(P['J0'] <= n + x < P['J1'] for x in hc): continue
                beta = (n**3 // pw) % H
                Y0 = n**3 - beta * pw
                wn = G(n) * conj(G(n+r)) * conj(G(n+u)) * G(n+r+u)
                inner = 0
                for t in range(H):
                    Y = Y0 + t*pw
                    vals = [F(Y + (n+x)**3 - n**3) for x in hc]
                    inner += vals[0] * conj(vals[1]) * conj(vals[2]) * vals[3]
                tot += wn * inner / H
            num += wgt * tot; Om += wgt
    return num / (Om * P['N0'])

def randfam(P, rng, kind='pm'):
    b = P['b']
    def one():
        if kind == 'pm': return [rng.choice((-1, 1)) for _ in range(b)]
        return [cmath.exp(2j*math.pi*rng.random()) for _ in range(b)]
    phi = [one() for _ in range(P['l3'] - P['mu'])]
    psi = [one() for _ in range(P['l2'] - P['mu'])]
    return phi, psi
