#!/usr/bin/env python3
"""Referee B, PR 326: the weighting convention of display (4) on small exact samples.

From the definitions of C4.77/C4.78/C4.80/C4.81 as their Lean sources state them:
  window xi N x w = integers j in [ceil(N x - xi), ceil(N (x+w) - xi));  sample = (j + xi)/N;
  I = window xi N (1/2) (1/4);  start w i = 1/2 + i w;  width M = 1/(4M);
  weight i = #window(start i, w) / #I;  cell w t = floor((t - 1/2)/w) (natural floor);
  observed = (1/#I) sum_{j in I} g_{cell(t)}(fract(R t^2), fract(R t^3));
  target(u) = sum_{i<M} weight_i u_i, here with u_i = integral over [0,1)^2 of g_i (exact antiderivative).
Values are formal sums sum_r c_r e(r) over rational phases r mod 1 with Gaussian-rational c_r: identities
are checked exactly as formal sums (e(r) for distinct r mod 1 are linearly independent over Q(i) only up to
cyclotomic relations, so an exact formal equality is a sufficient, and here the relevant, check); numerical
values are printed in floating point for orientation only.
These samples are far outside the record's hypotheses (b >= 500,010): they test conventions only.
"""
import random, math, cmath
from fractions import Fraction as Fr
from math import ceil, floor

def ceil_fr(x):
    return -((-x.numerator) // x.denominator)

def window(xi, N, x, w):
    return list(range(ceil_fr(N * x - xi), ceil_fr(N * (x + w) - xi)))

def fract(x):
    return x - (x.numerator // x.denominator)

def add(d, r, c):
    r = fract(r)
    u, v = d.get(r, (Fr(0), Fr(0)))
    d[r] = (u + c[0], v + c[1])

def scale(d, s):
    return {r: (u * s, v * s) for r, (u, v) in d.items()}

def sub(d1, d2):
    out = dict(d1)
    for r, c in d2.items():
        add(out, r, (-c[0], -c[1]))
    return {r: c for r, c in out.items() if c != (0, 0)}

def clean(d):
    return {r: c for r, c in d.items() if c != (0, 0)}

def value(d):
    return sum(complex(float(u), float(v)) * cmath.exp(2j * math.pi * float(r)) for r, (u, v) in d.items())

def integral_poly(a):
    """integral over [0,1)^2 of sum a_k e(k.z): per mode, antiderivative (e(k)-1)/(2 pi i k) = 0 for k != 0."""
    tot = (Fr(0), Fr(0))
    for (k1, k2), c in a.items():
        f1 = 1 if k1 == 0 else 0      # e(k1) - e(0) = 0 for integer k1
        f2 = 1 if k2 == 0 else 0
        tot = (tot[0] + c[0] * f1 * f2, tot[1] + c[1] * f1 * f2)
    return tot

rng = random.Random(3261)
def rand_poly(L, energy_one=False):
    a = {(k1, k2): (Fr(rng.randint(-6, 6), 7), Fr(rng.randint(-6, 6), 7))
         for k1 in range(-L, L + 1) for k2 in range(-L, L + 1)}
    if energy_one:
        e = sum(float(u * u + v * v) for (u, v) in a.values())
        s = Fr(1, int(math.ceil(math.sqrt(e))) + 1)
        a = {k: (u * s, v * s) for k, (u, v) in a.items()}
    return a

def run(R, N, xi, M, L, fract_first=True):
    w = Fr(1, 4 * M)
    I = window(xi, N, Fr(1, 2), Fr(1, 4))
    wins = [window(xi, N, Fr(1, 2) + i * w, w) for i in range(M)]
    cnt = [len(x) for x in wins]
    weights = [Fr(c, len(I)) for c in cnt]
    g = [rand_poly(L, energy_one=True) for _ in range(M)]
    # selector = window index, and < M
    sel_ok = True
    for j in I:
        t = (j + xi) / N
        c = ((t - Fr(1, 2)) / w).numerator // ((t - Fr(1, 2)) / w).denominator
        if not (0 <= c < M and j in wins[c]):
            sel_ok = False
    part_ok = sorted(j for x in wins for j in x) == I
    # observed as a formal sum
    obs = {}; obs_nofract = {}
    for j in I:
        t = (j + xi) / N
        c = ((t - Fr(1, 2)) / w).numerator // ((t - Fr(1, 2)) / w).denominator
        z1, z2 = R * t * t, R * t ** 3
        for (k1, k2), co in g[c].items():
            add(obs, k1 * fract(z1) + k2 * fract(z2), (co[0] / len(I), co[1] / len(I)))
            add(obs_nofract, k1 * z1 + k2 * z2, (co[0] / len(I), co[1] / len(I)))
    obs = clean(obs); obs_nofract = clean(obs_nofract)
    ints = [integral_poly(a) for a in g]
    tgt = {}
    for i in range(M):
        add(tgt, Fr(0), (weights[i] * ints[i][0], weights[i] * ints[i][1]))
    tgt = clean(tgt)
    # sum_i P_i * sum_{k != 0} a_i(k) S_i(k), S_i(k) = mean over window i of e(k.z(t))
    rhs = {}
    S = {}
    for i in range(M):
        for (k1, k2), co in g[i].items():
            if (k1, k2) == (0, 0):
                continue
            Sk = {}
            for j in wins[i]:
                t = (j + xi) / N
                add(Sk, k1 * R * t * t + k2 * R * t ** 3, (Fr(1, cnt[i]), Fr(0)))
            S[(i, k1, k2)] = Sk
            for r, (u, v) in Sk.items():
                # (co0 + i co1)(u + i v), v = 0 here
                add(rhs, r, (weights[i] * co[0] * u, weights[i] * co[1] * u))
    rhs = clean(rhs)
    ident = (sub(sub(obs, tgt), rhs) == {})
    diff = value(obs) - value(tgt)
    mass = sum(float(weights[i]) * abs(value(Sk)) ** 2 for (i, k1, k2), Sk in S.items())
    tgt_equal = sum(complex(float(x[0]), float(x[1])) for x in ints) / M
    return dict(R=R, N=N, xi=xi, M=M, L=L, nI=len(I), counts=cnt, sum_w=sum(weights), sel=sel_ok, part=part_ok,
                fract_same=(obs == obs_nofract), ident=ident, d2=abs(diff) ** 2, mass=mass,
                shift=abs(value(tgt) - tgt_equal), Nw=N * w, RN=Fr(R) / N)

cases = [(5, Fr(48), Fr(0), 3, 1), (7, Fr(97, 2), Fr(1, 3), 3, 2), (11, Fr(50), Fr(2, 7), 2, 2),
         (3, Fr(61, 3), Fr(5, 9), 2, 1), (13, Fr(80), Fr(1, 2), 5, 1), (2, Fr(33), Fr(0), 4, 0),
         (17, Fr(121, 2), Fr(3, 4), 3, 2), (9, Fr(40), Fr(1, 5), 4, 1)]
lines = ["Small exact samples (outside the record's hypotheses; conventions only). Grid conditions of C4.78 checked:"
         " 0 < R, 0 < N, M w = 1/4, N w >= 2, R/N <= 1."]
for cs in cases:
    r = run(*cs)
    assert r["Nw"] >= 2 and r["RN"] <= 1
    lines.append(f"R={r['R']} N={r['N']} xi={r['xi']} M={r['M']} L={r['L']}: #I={r['nI']} counts={r['counts']}"
                 f" sum P={r['sum_w']} selector=index<M {r['sel']} windows partition I {r['part']}"
                 f" fract irrelevant {r['fract_same']} identity obs - sum P*int = sum P*sum_(k!=0) a S exact {r['ident']}"
                 f" |diff|^2={r['d2']:.3e} <= mass={r['mass']:.3e} {r['d2'] <= r['mass'] + 1e-12}"
                 f" |target(P) - target(1/M)|={r['shift']:.3e}")
xi, N, M = Fr(1, 3), Fr(21), 3
w = Fr(1, 4 * M)
I = window(xi, N, Fr(1, 2), Fr(1, 4))
cnt = [len(window(xi, N, Fr(1, 2) + i * w, w)) for i in range(M)]
lines.append(f"The contributed illustration N=21, xi=1/3, M=3 rebuilt from the Lean windows: #I={len(I)} counts={cnt}"
             f" weights={[str(Fr(c, len(I))) for c in cnt]} (1/M = 1/3)")
with open("weights.out", "w") as fh:
    fh.write("\n".join(lines) + "\n")
print("\n".join(lines))
