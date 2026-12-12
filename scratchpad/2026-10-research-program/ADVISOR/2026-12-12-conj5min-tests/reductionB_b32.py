"""Reduction B at a prime base b = p + 1 (default b = 32): the advisor's explicit construction (answer 2, section 5),
its exact limiting count map (reductionB_engine, validated in base 8), rank, the affine solution, the chamber test,
and a piecewise-affine iteration across chambers (its 'Reduction A') when the solution leaves the first chamber.
Usage: reductionB_b32.py m [iterations] [b]   (b - 1 must be prime; offsets (52) are written for b = 32)"""
import sys, os, itertools, time, math
from fractions import Fraction as Fr
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from reductionB_engine import limiting_map
t_start = time.time()
m = int(sys.argv[1]); ITER = int(sys.argv[2]) if len(sys.argv) > 2 else 1
b = int(sys.argv[3]) if len(sys.argv) > 3 else 32
p = b - 1; d = p; P = p * p; q = b
assert m % (2 * (p - 1)) == 0
K0 = 10 ** 6
# ---- nominal offsets (52) (for b = 32; for other b the same shape with p in place of 31, 37 a prime > 3*(q-1)/... )
if b == 32:
    TS = 31 * 10 ** 8
    r = [109 * ((j * j) % 37) + (j ** 3) % 37 for j in range(32)]
    tnum0 = [465000000 + 12000000 * j + 31 * r[j] for j in range(32)]
else:
    raise SystemExit("offsets (52) are specified for b = 32 only")
t0 = [Fr(x, TS) for x in tnum0]
assert t0[0] == Fr(3, 20)
forms = [c for k in (1, 2, 3) for c in itertools.combinations_with_replacement(range(q), k)]
def order_of(tv):
    return sorted(range(len(forms)), key=lambda i: sum(tv[j] for j in forms[i]))
def min_gap(tv):
    s = sorted(sum(tv[j] for j in f) for f in forms)
    return min(y - x for x, y in zip(s, s[1:]))
print(f"b={b} m={m}: offsets (52): t1={float(t0[0])}, z={float(t0[-1]):.8f}, 3-sums distinct: {min_gap(tnum0) > 0}, min gap {min_gap(t0)} = {float(min_gap(t0)):.3g}", flush=True)
# ---- marginals (section 5.2)
t1, z = t0[0], t0[-1]
Q = Fr(5, b) - Fr(3, p)
Abar = [Q] + [(1 - Q) / (p - 1)] * (p - 1)
As0 = Q / (2 * (1 - t1))
Astar = [As0] + [(1 - As0) / (p - 1)] * (p - 1)
Ap = [(Abar[c] - (1 + t1 - z) * Astar[c]) / (z - t1) for c in range(p)]
w = [(t0[j + 1] - t0[j]) / (z - t1) for j in range(p)]     # w_1..w_31 indexed by digit 0..30
A = [[Ap[c] + (Fr(1 if c == j else 0) - w[c]) / 10 for c in range(p)] for j in range(p)]   # A_{j+1}
thr = Fr(1, 2 * (p - 1))
minentry = min(min(Astar), min(min(x) for x in A))
print(f"  marginals: min entry of A_*, A_j = {float(minentry):.5f} vs 1/(2(p-1)) = {float(thr):.5f}: (8) {'holds' if minentry > thr else 'FAILS'}", flush=True)
# ---- state strings (55)-(56)
def state_string(v):
    lam = [(2 * (p - 1) * v[a] - 1) / (p - 2) for a in range(p)]  # (60 v - 1)/29 at p = 31
    M0 = m // (2 * (p - 1))
    raw = [M0 * x for x in lam]
    n = [math.floor(x) for x in raw]
    rem = M0 - sum(n)
    order = sorted(range(p), key=lambda a: (-(raw[a] - n[a]), a))
    for a in order[:rem]: n[a] += 1
    s = []
    for a in range(p):
        Wa = []
        for rr in range(p):
            if rr != a: Wa += [a, rr]
        s += Wa * n[a]
    assert len(s) == m
    inv2 = pow(2, -1, p)
    c = [(inv2 * x) % p for x in s]
    c[-1] = (c[-1] - sum(c)) % p
    return c
states = [state_string(Astar)] + [state_string(A[j]) for j in range(p)] + [state_string(Astar)]
# ---- coefficients (57)-(58)
dd = [[0] * (q + 1) for _ in range(m)]   # dd[i][j], j = 1..32
for j in range(1, q + 1):
    acc = 0
    for i in range(m):
        acc += states[j][i] - states[j - 1][i]
        dd[i][j] = acc % p
Dm = [[-p * K0 + dd[i][j + 1] for j in range(q)] for i in range(m)]
Cm = [p * K0 + (states[0][i] - (sum(dd[i - 1][1:]) if i >= 1 else 0)) % p for i in range(m)]
Cmod = (sum(Cm) + sum(map(sum, Dm))) % p
Hc = (-Cmod) % p
HL = P
# sanity: states realised
for i in range(1, m - 1):
    for l in (0, 5, 32):
        y_after = l
        cv = (Cm[i] + sum(Dm[i][j] for j in range(l)) + sum(Dm[i - 1][j] for j in range(l, q))) % p
        assert cv == states[l][i], (i, l)
print(f"  states built: {len(states)} strings of length {m}; Hc={Hc}; {time.time() - t_start:.1f} s", flush=True)
target = Fr(5 * (m + 1), b)
tcur = list(t0); TScur = TS; tnumcur = list(tnum0)
history = []
for it in range(ITER):
    eng = limiting_map(b, d, m, Cm, Dm, Hc, HL, tnumcur, TScur, log=lambda s: print("   engine:", s, flush=True))
    N = [eng[2]['N'][c] + eng[3]['N'][c] for c in range(b)]
    J = [[eng[2]['J'][c][j] + eng[3]['J'][c][j] for j in range(q)] for c in range(b)]
    tot = sum(N)
    if it == 0:
        print('   N2/V', [round(float(x),3) for x in eng[2]['N']]); print('   N3/V', [round(float(x),3) for x in eng[3]['N']])
        print('   J col0', [str(J[c][0]) for c in range(b)]); print('   J col5', [str(J[c][5]) for c in range(b)])
    # unknowns: t_0..t_{q-2} (z = t_{q-1} fixed); equations: digits 0..b-2
    n_u = q - 1
    Mx = [[J[c][j] for j in range(n_u)] + [target - N[c]] for c in range(b - 1)]
    # exact elimination
    rows = [row[:] for row in Mx]; rank = 0; piv_cols = []
    for col in range(n_u):
        pr = next((r_ for r_ in range(rank, len(rows)) if rows[r_][col] != 0), None)
        if pr is None: continue
        rows[rank], rows[pr] = rows[pr], rows[rank]
        pv = rows[rank][col]
        rows[rank] = [x / pv for x in rows[rank]]
        for r_ in range(len(rows)):
            if r_ != rank and rows[r_][col] != 0:
                f = rows[r_][col]
                rows[r_] = [x - f * y for x, y in zip(rows[r_], rows[rank])]
        piv_cols.append(col); rank += 1
    consistent = all(any(x != 0 for x in row[:n_u]) or row[n_u] == 0 for row in rows)
    # smallest singular value (float) of the 31x31 Jacobian, per unit m
    import random as _r
    Jf = [[float(J[c][j]) / m for j in range(n_u)] for c in range(b - 1)]
    def matvec(Mt, v): return [sum(a * x for a, x in zip(row, v)) for row in Mt]
    JT = [list(col) for col in zip(*Jf)]
    def solve_f(Mt, rhs):
        n_ = len(rhs); Ab = [row[:] + [rhs[i]] for i, row in enumerate(Mt)]
        for c in range(n_):
            pr = max(range(c, n_), key=lambda r_: abs(Ab[r_][c])); Ab[c], Ab[pr] = Ab[pr], Ab[c]
            for r_ in range(c + 1, n_):
                f = Ab[r_][c] / Ab[c][c]
                Ab[r_] = [x - f * y for x, y in zip(Ab[r_], Ab[c])]
        x = [0.0] * n_
        for c in reversed(range(n_)):
            x[c] = (Ab[c][n_] - sum(Ab[c][k] * x[k] for k in range(c + 1, n_))) / Ab[c][c]
        return x
    smin = None
    if rank == n_u:
        v = [_r.random() for _ in range(n_u)]
        for _ in range(60):
            u = solve_f(JT, v); u = solve_f(Jf, u)   # (J^T J)^{-1} v
            nv = math.sqrt(sum(x * x for x in u)); v = [x / nv for x in u]
        smin = 1 / math.sqrt(nv)
    sol = None; inside = None; dt_max = None
    if rank == n_u and consistent:
        dt = [Fr(0)] * n_u
        for k, col in enumerate(piv_cols): dt[col] = rows[k][n_u]
        sol = [tcur[j] + dt[j] for j in range(n_u)] + [tcur[-1]]
        dt_max = max(abs(x) for x in dt)
        inside = order_of(sol) == order_of(tcur) and min_gap(sol) > 0
        # also: the global constraints
        glob = all(sol[j] < sol[j + 1] for j in range(q - 1)) and sol[-1] < 2 * sol[0] and 3 * sol[-1] < 1 and sol[0] > 0
    Bact = math.ceil(max(sum(abs(J[c][j]) * P for j in range(n_u)) for c in range(b)) / 2)
    print(f"  iteration {it}: sum N = {tot} (expected {5 * (m + 1)}); rank {rank}/{n_u}; consistent {consistent}; "
          f"sigma_min(J/m) ~ {smin}; max|dt| = {float(dt_max) if dt_max is not None else float('nan'):.3g}; "
          f"solution in this chamber: {inside}; global order constraints at solution: {glob if sol is not None else None}; "
          f"B_actual (65) = {Bact}; residual at current t: max|N-target| = {float(max(abs(x - target) for x in N)):.4g} V; {time.time() - t_start:.0f} s", flush=True)
    history.append((rank, inside, dt_max))
    if sol is None or inside: break
    # next chamber: round the solution to a fine grid and recompute
    TScur = TS * 1000
    tnumcur = [round(x * TScur) for x in sol]
    tcur = [Fr(x, TScur) for x in tnumcur]
    if min_gap(tnumcur) == 0:
        print("  rounded solution sits on a wall; stopping"); break
with open(f"reductionB_b{b}_m{m}_result.txt", "w") as f:
    f.write(repr(dict(m=m, history=[(r_, i_, str(d_)) for r_, i_, d_ in history], t=[str(x) for x in tcur])))
print("done", f"{time.time() - t_start:.0f} s")
