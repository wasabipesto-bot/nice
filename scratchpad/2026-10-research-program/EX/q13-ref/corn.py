"""Referee checks for EX/Q-CORNERS.md (independent code, pure Python).

mode 'sos b L D seed': random complex unimodular window functions; computes
  avgB from the definition (corners read from (n+h_c)^3, (n+h_c)^2 directly),
  U(r,s) from F = f 1_J for all |r|<R, |s|<S, Q, Diag, the identity Q = Diag + 2 Omega N0 avgB,
  SOS1 per r, SOS2 via G_m (||G G*||_HS^2), theta_m (power iteration on G G*), pi_m, and the sandwich
  (E^pi theta)^2 <= E^pi theta^2 <= N0^-1 sum theta^2 <= Qt <= E^pi theta, with Qt = Q/(R S N0), avgB = rho Qt - delta_D.
mode 'ex which': exact rational recomputation of the report's §2.5 rows 1 and 2 (b = 3, L = 5, D = 1, block {6}):
  avgB and avgD^(B,sh) = E_t avgB(f_t), f_t with n^3 + t b^(mu+varpi), from the families printed in the report.
"""
import sys, cmath, math, random
from fractions import Fraction as Fr

def setup(b, L, D):
    mu = L - D - 3; l3 = 2 * L + 4 * D; l2 = L + 4 * D
    return dict(b=b, L=L, D=D, mu=mu, l3=l3, l2=l2, q=b ** mu, M3=b ** (l3 - mu), M2=b ** (l2 - mu),
                R=b ** D, S=b ** D, J=(b ** (L - 1), b ** L))

def digits(x, b, k):
    out = []
    for _ in range(k): out.append(x % b); x //= b
    return out

def fval(P, phi, psi, m, shift=0):
    b = P['b']; q = P['q']
    x = ((m ** 3 + shift) // q) % P['M3']; y = (m * m // q) % P['M2']
    v = 1
    for i, d in enumerate(digits(x, b, P['l3'] - P['mu'])): v = v * phi[i][d]
    for i, d in enumerate(digits(y, b, P['l2'] - P['mu'])): v = v * psi[i][d]
    return v

def conj(z):
    return z.conjugate() if isinstance(z, complex) else z

def avgB(P, phi, psi, shift=0, exact=False):
    """Definition: Omega^-1 sum w_r w_s N0^-1 sum_{n in J(r,s)} prod_c F^(c)(X_c) G^(c)(Y_c), corners read directly."""
    b = P['b']; R, S = P['R'], P['S']; lo, hi = P['J']; N0 = hi - lo; q = P['q']
    one = Fr(1) if exact else 1.0
    tot = 0; Om = 0
    for r in range(1, R):
        for s in list(range(-(S - 1), 0)) + list(range(1, S)):
            wr = one - Fr(r, R) if exact else 1 - r / R
            ws = one - Fr(abs(s), S) if exact else 1 - abs(s) / S
            u = s * q; hs = (0, r, u, r + u)
            acc = 0
            for n in range(lo, hi):
                if not all(lo <= n + h < hi for h in hs): continue
                p = 1
                for c in range(4):
                    v = fval(P, phi, psi, n + hs[c], shift)
                    p = p * (conj(v) if c in (1, 2) else v)
                acc = acc + p
            tot = tot + wr * ws * acc; Om = Om + wr * ws
    return tot / (Om * N0)

def sos(b, L, D, seed):
    P = setup(b, L, D); rng = random.Random(seed)
    k3 = P['l3'] - P['mu']; k2 = P['l2'] - P['mu']
    phi = [[cmath.exp(2j * math.pi * rng.random()) for d in range(b)] for i in range(k3)]
    psi = [[cmath.exp(2j * math.pi * rng.random()) for d in range(b)] for i in range(k2)]
    lo, hi = P['J']; N0 = hi - lo; R, S, q = P['R'], P['S'], P['q']
    F = {n: fval(P, phi, psi, n) for n in range(lo, hi)}
    Fz = lambda n: F.get(n, 0)
    U = {}
    for r in range(-(R - 1), R):
        for s in range(-(S - 1), S):
            U[(r, s)] = sum(Fz(n) * conj(Fz(n + r)) * conj(Fz(n + s * q)) * Fz(n + r + s * q) for n in range(lo - R - S * q, hi + 1))
    wr = lambda r: 1 - abs(r) / R; ws = lambda s: 1 - abs(s) / S
    Q = sum(wr(r) * ws(s) * U[(r, s)] for (r, s) in U)
    Om = sum(wr(r) * ws(s) for r in range(1, R) for s in range(-(S - 1), S) if s != 0)
    aB_def = avgB(P, phi, psi)
    aB_U = sum(wr(r) * ws(s) * U[(r, s)] for r in range(1, R) for s in range(-(S - 1), S) if s != 0) / (Om * N0)
    inter = lambda x: len([n for n in range(lo, hi) if lo <= n + x < hi])
    Diag = N0 + sum(ws(s) * inter(s * q) for s in range(-(S - 1), S) if s != 0) + sum(wr(r) * inter(r) for r in range(-(R - 1), R) if r != 0)
    id_v = abs(Q - (Diag + 2 * Om * N0 * aB_def)) / abs(Q)
    # SOS1
    sos1 = 0
    for r in range(-(R - 1), R):
        lhs = sum(ws(s) * U[(r, s)] for s in range(-(S - 1), S))
        Z = lambda n: Fz(n + r) * conj(Fz(n))
        rhs = sum(abs(sum(Z(t + j * q) for j in range(S))) ** 2 for t in range(lo - R - S * q, hi + 1)) / S
        sos1 = max(sos1, abs(lhs - rhs) / max(1, abs(rhs)))
    # SOS2, theta, pi
    S4 = 0; HSsum = 0; th = []; pis = []
    for m in range(lo - R - S * q, hi + 1):
        G = [[Fz(m + i + j * q) for j in range(S)] for i in range(R)]
        GG = [[sum(G[i][j] * conj(G[i2][j]) for j in range(S)) for i2 in range(R)] for i in range(R)]
        hs2 = sum(abs(G[i][j]) ** 2 for i in range(R) for j in range(S))
        if hs2 == 0: continue
        S4 += sum(abs(GG[i][i2]) ** 2 for i in range(R) for i2 in range(R))
        x = [1.0 + 0.1 * i for i in range(R)]; lam = 0
        for _ in range(300):
            y = [sum(GG[i][i2] * x[i2] for i2 in range(R)) for i in range(R)]
            nr = math.sqrt(sum(abs(c) ** 2 for c in y))
            if nr == 0: break
            x = [c / nr for c in y]; lam = nr
        th.append(lam / (R * S)); pis.append(hs2 / (R * S * N0)); HSsum += hs2
    Q2 = S4 / (R * S)
    Qt = Q.real / (R * S * N0); rho = R * S / ((R - 1) * (S - 1)); dD = Diag / ((R - 1) * (S - 1) * N0)
    Ept = sum(p * t for p, t in zip(pis, th)); Ept2 = sum(p * t * t for p, t in zip(pis, th)); mean2 = sum(t * t for t in th) / N0
    print("sos b=%d L=%d D=%d seed=%d N0=%d R=S=%d q=%d" % (b, L, D, seed, N0, R, q))
    print("  avgB(def)=%.15f%+.2ei  avgB(from U)=%.15f  |Q-(Diag+2 Om N0 avgB)|/Q=%.2e  Diag=%d in [%d,%d]" % (
        aB_def.real, aB_def.imag, aB_U.real, id_v, Diag, N0, N0 * (R + S - 1)))
    print("  SOS1 worst rel err %.2e;  SOS2 |Q - (RS)^-1 sum||GG*||^2|/Q = %.2e;  sum ||G||_HS^2 = RS N0 ? %s" % (
        sos1, abs(Q - Q2) / abs(Q), abs(HSsum - R * S * N0) < 1e-6))
    print("  avgB vs rho Qt - delta_D: %.3e;  sandwich: (E th)^2=%.5f <= E th^2=%.5f <= N0^-1 sum th^2=%.5f <= Qt=%.5f <= E th=%.5f : %s" % (
        abs(aB_def.real - (rho * Qt - dD)), Ept ** 2, Ept2, mean2, Qt, Ept,
        Ept ** 2 <= Ept2 + 1e-12 and Ept2 <= mean2 + 1e-12 and mean2 <= Qt + 1e-12 and Qt <= Ept + 1e-12))
    print("  (avgB + delta_D)/rho = %.5f ; lower floor b^-D = %.4f" % ((aB_def.real + dD) / rho, b ** (-D)))

def ex(which):
    P = setup(3, 5, 1)
    if which == 'max':
        phi = [(1,-1,1),(-1,1,1),(-1,1,-1),(-1,1,-1),(-1,-1,1),(1,1,-1),(1,-1,1),(1,-1,-1),(-1,1,1),(-1,-1,-1),(1,-1,-1),(-1,-1,-1),(-1,-1,1)]
        psi = [(-1,1,1),(-1,-1,1),(1,1,-1),(1,-1,-1),(-1,-1,1),(1,1,1),(1,1,-1),(-1,-1,1)]
    else:
        phi = [(1,1,-1),(-1,-1,-1),(-1,-1,-1),(-1,1,-1),(1,-1,-1),(1,1,-1),(1,1,1),(-1,-1,1),(-1,1,1),(-1,1,1),(-1,1,1),(1,-1,1),(-1,-1,-1)]
        psi = [(-1,-1,1),(1,1,-1),(1,-1,1),(1,1,-1),(-1,-1,1),(-1,-1,1),(-1,1,-1),(-1,-1,1)]
    phi = [[Fr(x) for x in t] for t in phi]; psi = [[Fr(x) for x in t] for t in psi]
    assert len(phi) == P['l3'] - P['mu'] and len(psi) == P['l2'] - P['mu']
    a = avgB(P, phi, psi, exact=True)
    blockpos = 6; sh = P['b'] ** blockpos
    d = sum(avgB(P, phi, psi, shift=t * sh, exact=True) for t in range(3)) / 3
    print("ex %s b=3 L=5 D=1 block {6}: avgB = %s, avgD^(B,sh) = %s, difference = %s (%.4f)" % (which, a, d, a - d, float(a - d)))

if __name__ == '__main__':
    if sys.argv[1] == 'sos': sos(*[int(x) for x in sys.argv[2:6]])
    else: ex(sys.argv[2])
