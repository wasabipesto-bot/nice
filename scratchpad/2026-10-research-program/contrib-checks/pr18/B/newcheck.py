# Referee B, PR 18. The contribution's new marginals checked against List 1 (P1..P8) at every base in [lo, hi].
# My own code, from the mathematics (V2 Definitions 2.3, 2.6, 5.1, 5.3 and column formula (i) of V2 §7; the
# contribution's Definition of X, Y, A', A_*). Exact: Fractions, and integers over common denominators for the
# naive O(p^2) loops.  Usage: python3 -I newcheck.py <dir of v2lib> <lo> <hi> [fd]
import sys, time
sys.path.insert(0, sys.argv[1])
from fractions import Fraction as Fr
from math import gcd
from v2lib import u_vec, offsets

lo, hi = int(sys.argv[2]), int(sys.argv[3])
FD = set(int(x) for x in sys.argv[4].split(",")) if len(sys.argv) > 4 else set()
T0 = time.time()
EPS = Fr(1, 20)
T1 = Fr(3, 20)


def lcm(a, b):
    return a // gcd(a, b) * b


def new_marginals(b, u, off):
    p = b - 1
    sigma, eps0, t0, z, rho, w = off
    s = z - T1
    Q = Fr(5, b) - 3 * u[0]
    Abar = [Q] + [(Fr(5, b) - 3 * u[c]) / 2 for c in range(1, p)]
    X = 10 * Q / 17
    Y = (Q - (1 - s) * X) / s
    Ap = [Y] + [(1 - Y) / (p - 1)] * (p - 1)
    sAp1 = s * Ap[1]
    Astar = [(Abar[0] - s * Y) / (1 - s)] + [(Abar[c] - sAp1) / (1 - s) for c in range(1, p)]
    return dict(s=s, Q=Q, Abar=Abar, X=X, Y=Y, Ap=Ap, Astar=Astar)


def mixture_S(p, tnodes, seq):
    """V2 §7 (i) / my P3: the square's ideal digit law for boundaries tnodes[0..q+1] (tnodes[0]=0, tnodes[q+1]=1)
    and state vectors seq[0..q] (each indexed by residues 0..p-1). Returns list S[0..p] (digits). Works with any
    exact number type (Fractions or integers with implicit denominators)."""
    q = p + 1
    S = [0] * (p + 1)
    t1, tq = tnodes[1], tnodes[q]
    for l in range(q + 1):
        lam = tnodes[l + 1] - tnodes[l]
        v = seq[l]
        for a in range(1, p):
            S[a] += lam * v[a]
        if l == 0:
            S[0] += lam * v[0]                       # psi_0(0) = e_0
        elif l < q:
            S[p] += lam * v[0]                       # psi_l(0) = e_p, 1 <= l <= q-1
        else:
            S[p] += (2 * t1 - tq) * v[0]             # (1 - t_q) psi_q(0) = (2t_1 - t_q) e_p + (1 - 2t_1) e_0
            S[0] += (tnodes[q + 1] - 2 * t1) * v[0]
    return S


worst = None
fails = {}
rows = []


def fail(b, what):
    fails.setdefault(what, []).append(b)


for b in range(lo, hi + 1):
    p = b - 1
    q = p + 1
    u1, u2, u = u_vec(b, "law")
    off = offsets(p)
    sigma, eps0, t0, z, rho, w = off
    M = new_marginals(b, u, off)
    s, Q, Abar, X, Y, Ap, Astar = (M[k] for k in ("s", "Q", "Abar", "X", "Y", "Ap", "Astar"))
    thr = Fr(1, 2 * (p - 1))

    # --- the contribution's (1), (2) and intermediate bounds, on exact data
    for nm, v in (("u1", u1), ("u2", u2), ("u", u)):
        if not (p - 1) * max(v) <= 1: fail(b, "(1a) (p-1)u_c<=1 [" + nm + "]")
        if not p * (p - 1) * v[0] >= p - 3: fail(b, "(1b) p(p-1)u_0>=p-3 [" + nm + "]")
    if not Fr(237, 2000) <= s <= Fr(1, 8): fail(b, "s in [237/2000,1/8]")
    if not (p - 1) * max(w[1:]) <= Fr(67, 64): fail(b, "(p-1)w<=67/64")
    if not (p - 1) * Q >= Fr(3, 2): fail(b, "(2) (p-1)Q>=3/2")
    if not (p - 1) * min(Abar[1:]) >= Fr(3, 4): fail(b, "(2) (p-1)Abar_c>=3/4")
    if not Q <= Fr(11, 100): fail(b, "(2) Q<=11/100")
    if not (p - 1) * X >= Fr(15, 17): fail(b, "(p-1)X>=15/17")
    if not (X <= Y and Y == (1 + Fr(7, 10) / s) * X and Y < Fr(447, 1000)): fail(b, "X<=Y<447/1000")
    if not (p - 1) * min(Ap) >= Fr(553, 1000): fail(b, "(p-1)A'>=553/1000")

    # --- P1: sums
    if not (sum(Abar) == 1 and sum(Ap) == 1 and sum(Astar) == 1 and sum(w[1:]) == 1): fail(b, "P1 sums")
    if not (Astar[0] == X and Astar[0] == Q / (2 * (1 - T1))): fail(b, "(A_*)_0 = X = Q/1.7 (V2's value)")
    # V2's own A'_0 (unchanged):
    if not Y == (Q - (1 + T1 - z) * X) / (z - T1): fail(b, "A'_0 = V2's value")

    # --- integers over a common denominator for the naive loops
    ew = [EPS * w[c + 1] for c in range(p)]            # eps * w_{c+1}, indexed by residue c
    Dn = 1
    for x in Ap[:2] + Astar + ew + [EPS]:
        Dn = lcm(Dn, x.denominator)
    apI = [int(x * Dn) for x in Ap]
    asI = [int(x * Dn) for x in Astar]
    ewI = [int(x * Dn) for x in ew]
    eI = int(EPS * Dn)
    # all states, all entries (naive): seq[0] = A_*, seq[l] = A_l (1<=l<=p), seq[q] = A_*
    seq = [asI]
    mn_inner = None
    for l in range(1, p + 1):
        v = [apI[c] - ewI[c] for c in range(p)]
        v[l - 1] += eI
        if sum(v) != Dn: fail(b, "P1 sum A_l")
        m_ = min(v)
        if mn_inner is None or m_ < mn_inner[0]: mn_inner = (m_, l, v.index(m_))
        seq.append(v)
    seq.append(asI)
    mn_outer = min(asI)
    # --- P2: every entry >= 1/(2(p-1))
    if not (2 * (p - 1) * mn_inner[0] >= Dn): fail(b, "P2 inner A_l")
    if not (2 * (p - 1) * mn_outer >= Dn): fail(b, "P2 outer A_*")
    if not (max(asI) <= Dn and min(asI) > 0): fail(b, "P1 A_* in [0,1]")
    scaled_min = min(Fr((p - 1) * mn_inner[0], Dn), Fr((p - 1) * mn_outer, Dn))
    rows.append((b, scaled_min, Fr((p - 1) * mn_outer, Dn), Fr((p - 1) * mn_inner[0], Dn), asI.index(mn_outer), mn_inner[1], mn_inner[2]))
    if worst is None or scaled_min < worst[0]: worst = (scaled_min, b)

    # --- P3 + P4: the true mixture at t0 gives 2S + 3u = 5/b at every digit (naive double sum, integers)
    Dt = 1
    for x in t0[1:]:
        Dt = lcm(Dt, x.denominator)
    tn = [0] + [int(x * Dt) for x in t0[1:]] + [Dt]
    assert all(tn[i] < tn[i + 1] for i in range(q + 1)) and tn[q] < 2 * tn[1]
    S = mixture_S(p, tn, seq)
    DD = Dt * Dn
    if sum(S) != DD: fail(b, "P3 sum S = 1")
    if not all(2 * Fr(S[c], DD) + 3 * u[c] == Fr(5, b) for c in range(p + 1)): fail(b, "P4 2S(t0)+3u = 5/b")
    if not u[0] == u[p]: fail(b, "P5 u_0 = u_p")
    # mean inner state = A'
    if not all(sum((tn[l + 1] - tn[l]) * seq[l][c] for l in range(1, p + 1)) * Dn == (tn[q] - tn[1]) * apI[c] * Dn for c in (0, 1, p // 2, p - 1)):
        fail(b, "sum_l w_l A_l = A'")

    # --- P6: J from the mixture (analytic columns: dS/dt_j = Psi_{j-1} - Psi_j (+ 2A_*0 (e_p - e_0) for j = 1))
    def Psi(l):
        v = seq[l]
        out = [0] * (p + 1)
        for a in range(1, p): out[a] = v[a]
        if l == 0: out[0] = v[0]
        else: out[p] = v[0]              # includes l = q (its t_q-derivative sends residue 0 to digit p)
        return out
    cols = {}
    prev = Psi(0)
    for j in range(1, q + 1):
        cur = Psi(j)
        col = [prev[c] - cur[c] for c in range(p + 1)]
        if j == 1:
            col[p] += 2 * asI[0]; col[0] -= 2 * asI[0]
        cols[j] = col
        prev = cur
    okJ = True
    # row 0: only column 1, value -X
    if cols[1][0] != -asI[0] or asI[0] <= 0: okJ = False
    for j in range(2, p + 1):
        col = cols[j]
        if col[0] != 0: okJ = False
        for c in range(1, p):
            want = eI * ((c == j - 2) - (c == j - 1))
            if col[c] != want: okJ = False
    if not okJ: fail(b, "P6 structure of J")
    for j in range(1, q + 1):
        if sum(cols[j]) != 0 or sum(abs(x) for x in cols[j]) > 3 * Dn: fail(b, "column sums / norm<=3")
    # inverse by the triangular solve on MY J (rows 0..p-1, columns 1..p), each unit right-hand side; verify J tau = r
    Xf = Fr(asI[0], Dn)
    iota = (1 + 3 / Xf) / EPS
    c1 = [Fr(cols[1][c], Dn) for c in range(p)]         # column 1, rows 0..p-1
    maxent = Fr(0)
    # right-hand side e_0 (Fractions; the only one that involves column 1)
    r = [Fr(0)] * p
    r[0] = Fr(1)
    tau = [None] * (p + 2)                               # tau[1..p], tau[p+1] = 0
    tau[1] = r[0] / c1[0]
    tau[p + 1] = Fr(0)
    # rows c = 1..p-1: c1[c] tau_1 + J[c][c+1] tau_{c+1} + J[c][c+2] tau_{c+2} = r_c with J[c][c+1] = -eps, J[c][c+2] = +eps
    for c in range(p - 1, 0, -1):
        tau[c + 1] = tau[c + 2] - (r[c] - c1[c] * tau[1]) / EPS
    for c in range(p):                                   # verify with the actual integer columns
        lhs = c1[c] * tau[1]
        if c >= 1:
            lhs += Fr(cols[c + 1][c], Dn) * tau[c + 1]
            if c + 2 <= p: lhs += Fr(cols[c + 2][c], Dn) * tau[c + 2]
        if lhs != r[c]:
            fail(b, "P6 J tau = e_0"); break
    maxent = max(abs(x) for x in tau[1:p + 1])
    # right-hand sides e_rr, rr >= 1: tau_1 = 0, integers in units of 1 (tau entries are multiples of 1/eps = 20)
    for rr in range(1, p):
        tauI = [0] * (p + 2)
        for c in range(p - 1, 0, -1):
            tauI[c + 1] = tauI[c + 2] - (20 if c == rr else 0)
        for c in range(1, p):
            lhs = cols[c + 1][c] * tauI[c + 1] + (cols[c + 2][c] * tauI[c + 2] if c + 2 <= p else 0)
            if lhs != (Dn if c == rr else 0):
                fail(b, "P6 J tau = e_c"); break
        m_ = max(abs(x) for x in tauI[1:p + 1])
        if m_ > maxent: maxent = Fr(m_)
    if not maxent <= iota: fail(b, "P6 |J^-1|_{1->inf} <= iota")
    if not iota <= 120 * p: fail(b, "iota <= 120p")
    rows[-1] = rows[-1] + (maxent, iota)

    # --- optional: finite-difference J from full re-evaluation of the mixture (validates the analytic columns)
    if b in FD:
        S0 = S
        for j in range(1, q + 1):
            tn2 = tn[:]
            tn2[j] += 1                                  # S is affine in t: the difference quotient is exact
            S2 = mixture_S(p, tn2, seq)
            col = [S2[c] - S0[c] for c in range(p + 1)]  # in units 1/(Dt*Dn) per unit 1/Dt of t  => entries/Dn
            if col != cols[j]: fail(b, "finite-difference J == analytic J")

print("bases %d..%d: %d checked, %.1f s" % (lo, hi, hi - lo + 1, time.time() - T0))
print("FAILURES:", fails if fails else "none")
print("smallest (p-1)*entry over all new state vectors: %s = %.6f at b = %d" % (worst[0], float(worst[0]), worst[1]))
print("b  min(p-1)*entry  outer  inner  argmin_outer_c  argmin_inner(l,c)  max|J^-1 entry|  iota")
for r in rows:
    print("%3d  %.6f  %.6f  %.6f  c=%d  l=%d,c=%d  %.3f  %.3f" % (r[0], float(r[1]), float(r[2]), float(r[3]), r[4], r[5], r[6], float(r[7]), float(r[8])))
