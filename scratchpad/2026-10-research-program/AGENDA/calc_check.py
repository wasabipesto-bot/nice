# calc_check.py: exact check of the general lane calculus of LINE-A-STEP1.md on toy sizes.
#
# Root: p n = head + b^E A(B^-1), b = p + 1, B = b^m, A(X) = u(X) + p H(X) + p^2 T(X) with
#   u = sum_j eps_j X^{sigma_j} (sum eps_j = 0), g = u/(1-X) (run digits), G = g/(1-X), Sg = sum g,
#   H_i = D* g(i) + rho_j [i = sigma_j],  D* = (Jd p - m)/3,
#   T_i = -D*^2 G(i) [i < deg] + c_{seg(i)} [i < deg] + theta_j [i = sigma_j].
# Claims checked here against the exact polynomial powers A^3 mod p^3 and A^2 mod p^2 (prefix residues
# W_t = sum_{nu<=t} [A^3]_nu B^(t-nu), W'_t likewise), with pi_j(nu) = P2(nu - sigma_j), P2 = prefix sums of u^2:
#   (C1) W_t  = P3(t)  (mod p),            P3 = prefix sums of u^3 = sum_j eps_j pi_j
#   (C2) (W_t - P3)/p = v'(t) (mod p),      v' = sum_j varrho_j pi_j,  varrho_j = 3 rho_j - m eps_j
#   (C3) at interior t+1: (W_{t+1} - W_t)/p^2 = lambda(t+1) (mod p), lambda = sum_j Lambda_j pi_j,
#        Lambda_j = st varrho_j + kappa0 eps_j + 3 (c_j - c_{j-1}) + [j = last] 3 D*^2 Sg,
#        st = m + 2 D*, kappa0 = C(m,2) + Jd + 2 m D*
#   (C4) sum_j Lambda_j = (m/3) (sum_j varrho_j + m Sg) (mod p)   [as 3 sum Lambda = m (sum varrho + m Sg)]
#   (C5) W'_t = P2(t) (mod p) and (W'_t - P2)/p = st PP2(t) - m P2(t) + 2 sum_j rho_j g(t - sigma_j) (mod p)
#   (C6) the phases: replacing theta by theta + dtheta moves the level-2 value of W_t by 3 sum_j dtheta_j pi_j
import random, sys

def pmul(A, B, M):
    out = [0] * (len(A) + len(B) - 1)
    for i, a in enumerate(A):
        if a == 0: continue
        for j, b in enumerate(B):
            out[i + j] = (out[i + j] + a * b) % M
    return out

def prefix(L):
    out = []; s = 0
    for x in L:
        s += x; out.append(s)
    return out

def build(p, m, Jd, eps, sig, rho, cseg, theta):
    deg = sig[-1]
    u = [0] * (deg + 1)
    for e, s in zip(eps, sig): u[s] += e
    assert sum(eps) == 0
    g = prefix(u); assert g[deg] == 0
    G = prefix(g); Sg = G[deg - 1]
    assert (Jd * p - m) % 3 == 0
    Ds = (Jd * p - m) // 3
    seg = []
    for i in range(deg):
        j = max(jj for jj in range(len(sig)) if sig[jj] <= i)
        seg.append(j)
    H = [Ds * g[i] for i in range(deg + 1)]
    T = [(-Ds * Ds * G[i] + cseg[seg[i]]) if i < deg else 0 for i in range(deg + 1)]
    for j, s in enumerate(sig):
        H[s] += rho[j]; T[s] += theta[j]
    A = [u[i] + p * H[i] + p * p * T[i] for i in range(deg + 1)]
    return dict(u=u, g=g, G=G, Sg=Sg, Ds=Ds, A=A, deg=deg)

def residues(p, m, A, e):
    M = p ** e
    Am = [a % M for a in A]
    P = Am
    for _ in range(e - 1): P = pmul(P, Am, M)
    B = pow(p + 1, m, M)
    W = []; w = 0
    for t in range(len(P)):
        w = (w * B + P[t]) % M
        W.append(w)
    return W

def check(p, m, Jd, eps, sig, seed):
    rnd = random.Random(seed)
    Jn = len(sig); deg = sig[-1]
    rho = [rnd.randrange(p) for _ in range(Jn)]
    cseg = [rnd.randrange(p) for _ in range(Jn - 1)]
    theta = [rnd.randrange(p) for _ in range(Jn)]
    R = build(p, m, Jd, eps, sig, rho, cseg, theta)
    u, g, Sg, Ds = R['u'], R['g'], R['Sg'], R['Ds']
    u2 = pmul(u, u, 10 ** 30); u2 = [x if x < 5 * 10 ** 29 else x - 10 ** 30 for x in u2]
    u3 = pmul(u2, u, 10 ** 30); u3 = [x if x < 5 * 10 ** 29 else x - 10 ** 30 for x in u3]
    P2 = prefix(u2); P3 = prefix(u3); PP2 = prefix(P2)
    def P2at(x): return P2[x] if 0 <= x < len(P2) else 0
    def gat(x): return g[x] if 0 <= x <= deg else 0
    W3 = residues(p, m, R['A'], 3)
    W2 = residues(p, m, R['A'], 2)
    st = m + 2 * Ds
    kap0 = m * (m - 1) // 2 + Jd + 2 * m * Ds
    vr = [3 * rho[j] - m * eps[j] for j in range(Jn)]
    cc = cseg + [0]
    Lam = [(st * vr[j] + kap0 * eps[j] + 3 * (cc[j] - (cc[j - 1] if j > 0 else 0))
            + (3 * Ds * Ds * Sg if j == Jn - 1 else 0)) % p for j in range(Jn)]
    bad = {1: 0, 2: 0, 3: 0, 4: 0, 5: 0, 6: 0}
    triple = set(a + b + c for a in sig for b in sig for c in sig)
    for t in range(3 * deg):
        pi = [P2at(t - s) for s in sig]
        if (W3[t] - P3[t]) % p: bad[1] += 1
        vpred = sum(vr[j] * pi[j] for j in range(Jn)) % p
        if ((W3[t] - P3[t]) // p - vpred) % p: bad[2] += 1
        if t + 1 < 3 * deg and (t + 1) not in triple:
            pin = [P2at(t + 1 - s) for s in sig]
            lam = sum(Lam[j] * pin[j] for j in range(Jn)) % p
            if (W3[t + 1] - W3[t]) % (p * p): bad[3] += 1
            elif ((W3[t + 1] - W3[t]) // (p * p) - lam) % p: bad[3] += 1
    if (3 * sum(Lam) - m * (sum(vr) + m * Sg)) % p: bad[4] += 1
    for t in range(2 * deg):
        if (W2[t] - P2[t]) % p: bad[5] += 1
        ypred = (st * PP2[t] - m * P2[t] + 2 * sum(rho[j] * gat(t - sig[j]) for j in range(Jn))) % p
        if ((W2[t] - P2[t]) // p - ypred) % p: bad[5] += 1
    # (C6) phases
    dth = [rnd.randrange(p) for _ in range(Jn)]
    R2 = build(p, m, Jd, eps, sig, rho, cseg, [(a + b) for a, b in zip(theta, dth)])
    W3b = residues(p, m, R2['A'], 3)
    for t in range(3 * deg):
        pi = [P2at(t - s) for s in sig]
        d = (W3b[t] - W3[t])
        if d % (p * p): bad[6] += 1
        elif (d // (p * p) - 3 * sum(dth[j] * pi[j] for j in range(Jn))) % p: bad[6] += 1
    return bad, dict(P2=sorted(set(P2[:2 * deg])), P3=sorted(set(P3[:3 * deg])), Sg=Sg)

if __name__ == "__main__":
    cases = [
        ("1 - X^s (C6A)", [1, -1], [0, 14]),
        ("1 - 2X^a + X^b", [1, -2, 1], [0, 5, 17]),
        ("1 - 2X^a + X^b, b<2a", [1, -2, 1], [0, 9, 14]),
        ("1 + X^a - 2X^b", [1, 1, -2], [0, 6, 15]),
        ("1 - X^a - X^b + X^c", [1, -1, -1, 1], [0, 4, 11, 19]),
        ("1 - X^a + X^b - X^c", [1, -1, 1, -1], [0, 5, 9, 16]),
        ("1 - 3X^a + 2X^b", [1, -3, 2], [0, 4, 13]),
    ]
    tot = 0
    for name, eps, sig in cases:
        for (p, m, Jd) in [(101, 5, 2), (127, 10, 1), (511, 7, 1), (8191, 40, 2), (2047, 20, 1), (997, 16, 1)]:
            if (Jd * p - m) % 3:
                Jd = 3 - Jd
            if (Jd * p - m) % 3: continue
            for seed in range(3):
                bad, info = check(p, m, Jd, eps, sig, seed)
                tot += 1
                if any(bad.values()):
                    print("FAIL", name, p, m, Jd, seed, bad)
        print("checked", name, "P2 values", info['P2'], "P3 values", info['P3'], "Sg", info['Sg'])
    print("cases run:", tot)
