# Numerical tests of Lemmas 4, 5, 6, 8 and the section 5 inversion on real long ends (exact digits, float sums).
import sys, math, cmath, random, time
sys.path.insert(0, '/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII5/check2')
from ends import *

PI = math.pi
def Fh(t):
    t = abs(t)
    return 0.0 if t >= 2 else (2 - t + math.sin(PI * t) / PI) / 4

def ee(z):
    return cmath.exp(2j * PI * z)

def run(m, x, end, frac, stats):
    b = m + 1
    E = frac
    T = (E - 5) // 2
    if T < 2:
        return
    X = x ** 3
    m3 = m ** 3
    if end == 'J':
        sqd = badic_digits(x * x, m * m, b, 2 * T + 1)
        P = list(range(2, 2 * T + 1))           # square positions
        ys = {p: sqd[p] for p in P}
        cpos = [-(j + 1) for j in range(2 * T - 1)]  # k = -j-1
        cdig = badic_digits(-X, m3, b, 2 * T - 1)
        cd = {-(j + 1): cdig[j] for j in range(2 * T - 1)}
        k0 = -T
        kc = T + 1
        x2 = x * x; q2, s = divmod(x2, m)
        lpos = {p: (p * s - q2 - 1) % m for p in P}
    else:
        z2, z3 = z23(x, m)
        sq = frac_digits(x * x, m * m, b, z2 + 2 * T)
        cu = frac_digits(X, m3, b, z3 + 2 * T)
        P = list(range(z2 + 1, z2 + 2 * T))
        ys = {p: sq[p - 1] for p in P}
        cd = {j - 1: cu[j - 1] for j in range(z3 + 1, z3 + 2 * T)}  # cube digit j <-> k = j-1
        k0 = z3 + T - 1
        kc = z2 + T
        x2 = x * x; q2, s = divmod(x2, m)
        lpos = {p: (q2 + p * s) % m for p in P}
    # distinctness (should hold since end >= E)
    allv = list(ys.values()) + list(cd.values())
    assert len(set(allv)) == len(allv), (m, x, end)
    a = [lpos[kc + i] for i in range(T)]
    bb = [(j * s) % m for j in range(T)]
    n2 = (T + 1) // 2
    ia = sorted(range(T), key=lambda i: a[i]); jb = sorted(range(T), key=lambda j: bb[j])
    if a[ia[T - n2]] >= bb[jb[n2 - 1]]:
        I, J, eps = ia[T - n2:], jb[:n2], 0
    else:
        I, J, eps = ia[:n2], jb[T - n2:], 1
    for i in I:
        for j in J:
            dlt = a[i] - bb[j]
            assert (dlt >= 0) == (eps == 0)
            A = (s + 1) if end == 'J' else (-s)
            assert (ys[kc + i - j] - (A + eps * m + dlt)) % b == 0
    # law v
    v = {}
    for i in I:
        for j in J:
            p = kc + i - j
            v[p] = v.get(p, 0) + 1.0 / (n2 * n2)
    # V(h), |h| < 2b
    V = {}
    for h in range(-2 * b + 1, 2 * b):
        V[h] = sum(w * ee(-h * y / b) for y, w in ((ys[p], w) for p, w in v.items()))
    mass = sum(Fh(h / b) * abs(V[h]) for h in V)
    stats['mass_ratio'] = max(stats.get('mass_ratio', 0), mass / (b / n2))
    # U(h) exact phases
    Nk = {}
    for kap in range(-T + 1, T):
        k = k0 + kap
        Nk[kap] = (X * (k * (k - 1) // 2) * m * m + X * k * m + X) % m3
    w = {kap: (T - abs(kap)) / T ** 2 for kap in Nk}
    U = {}
    for h in range(1, 2 * b):
        U[h] = sum(w[kap] * ee(((h * Nk[kap]) % m3) / m3) for kap in Nk)
    def Uf(h):
        if h == 0:
            return 1.0
        return U[h] if h > 0 else U[-h].conjugate()
    # signed certificate sum
    S = sum(Fh(h / b) * ee(-h / (2 * b)) * V[h] * Uf(h) for h in V)
    stats['signed_max'] = max(stats.get('signed_max', -9), S.real)
    epsb = 2 * Fh(2 - 2 / b) + 2 * Fh(2 - 1 / b)
    tot = sum(Fh(h / b) * abs(V[h]) * abs(Uf(h)) for h in V if 0 < abs(h) < 2 * m)
    stats['cert_ratio_min'] = min(stats.get('cert_ratio_min', 1e9), tot / (0.5 - epsb))
    dT = (0.5 - epsb) / (b / n2 - 0.5)
    mx = max(abs(U[h]) for h in range(1, 2 * m))
    stats['maxU_over_delta_min'] = min(stats.get('maxU_over_delta_min', 1e9), mx / dT)
    # Lemma 8 and the inversion for every h
    for h in range(1, 2 * m):
        gg = math.gcd(h, m)
        p, l = h // gg, m // gg
        e0 = math.gcd(l, X)
        r = l // e0
        eta = 0.5 if r % 2 == 0 else 0.0
        if r >= T:
            AT = math.sqrt(r) / T
        else:
            N = (T - 1) // r
            AT = math.sqrt(r) * (T * (2 * N + 1) - r * N * (N + 1)) / T ** 2
        BTr = (1 + r * r / (4 * T * T)) / math.sqrt(r)
        uh = abs(U[h])
        stats['L8i'] = max(stats.get('L8i', 0), uh / AT)
        assert AT <= BTr + 1e-12
        # theta = || pX/(e0 m) + eta ||, exactly
        num = (p * X + (e0 * m // 2 if r % 2 == 0 else 0)) % (e0 * m)
        tau1 = num if num <= e0 * m // 2 else num - e0 * m
        th = abs(tau1) / (e0 * m)
        if th > 0:
            cb = r ** 1.5 / (T * T * math.sin(PI * th) ** 2)
            stats['L8ii'] = max(stats.get('L8ii', 0), uh / cb)
        if uh >= dT:
            stats['nfreq'] = stats.get('nfreq', 0) + 1
            ur = r ** 0.75 / (T * math.sqrt(dT))
            if ur < 1:
                bound = e0 * m * math.asin(ur) / PI
                stats['tau_ratio'] = max(stats.get('tau_ratio', 0), abs(tau1) / bound)
                if tau1 == 0:
                    stats['tau_zero'] = stats.get('tau_zero', 0) + 1
    stats['n'] = stats.get('n', 0) + 1


if __name__ == '__main__':
    random.seed(int(sys.argv[1]) if len(sys.argv) > 1 else 1)
    t0 = time.time()
    stats = {}
    ms = [int(a) for a in sys.argv[2:]] or [600, 720, 840, 1000, 1101, 1200]
    for m in ms:
        B = Base(m)
        E0 = -(-m // 30)
        cands = []
        for x in range(1, m):
            if B.probe_low(x, E0):
                J = J_exact(x, m, B.L - 1)
                if J >= E0:
                    cands.append((x, 'J', J))
            z2, z3 = z23(x, m)
            if B.probe_high(x, E0, z2, z3):
                K = K_exact(x, m, B.L - 1)[0]
                if K >= E0:
                    cands.append((x, 'K', K))
        cands.sort(key=lambda c: -c[2])
        sel = cands[:3] + random.sample(cands[3:], min(3, max(0, len(cands) - 3)))
        for x, e, ln in sel:
            run(m, x, e, ln, stats)
        print(m, "cands", len(cands), "tested", [(x, e, ln) for x, e, ln in sel], round(time.time() - t0, 1), flush=True)
    print(stats)
