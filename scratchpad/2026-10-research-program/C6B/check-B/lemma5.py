# Checker B: true digits at every used position vs Part 1 Lemma 5 (a), (b) formulas.  python lemma5.py k j ell0 aNum cNum
import sys, json, gc
import numpy as np
from member import params, build_n, digits_from_bytes, canonical_j
k, j, ell0, an, cn = map(int, sys.argv[1:6])
b = 1 << k; p = b - 1
if j == 0: j = canonical_j(k)[0]
a = an * p // 180; c = cn * p // 180
P = params(k, j, ell0, a, c)
m, s, E, o = P['m'], P['s'], P['E'], P['o']
n = build_n(P); n2 = n * n; n3 = n2 * n; del n
l2 = (n2.bit_length() + k - 1) // k; l3 = (n3.bit_length() + k - 1) // k
d2 = digits_from_bytes(n2.to_bytes((n2.bit_length() + 7) // 8 + 8, 'little'), k, l2); del n2
d3 = digits_from_bytes(n3.to_bytes((n3.bit_length() + 7) // 8 + 8, 'little'), k, l3); del n3
rho = o % m; rho2 = (2 * o) % m
X2 = set(range(m - 9, m)); X1 = X2 | {(m - 1 - rho - dd) % m for dd in range(9)}
X0 = X1 | {(m - 1 - rho2 - dd) % m for dd in range(9)}
Y1 = set(range(m - 6, m)); Y0 = Y1 | {(m - 1 - rho - dd) % m for dd in range(6)}
v0, v2, v1c, w1, lam = P['v0'], P['v2'], P['v1c'], P['w1'], P['lam']
st = (m + 2 * P['J'] * p) // 3
out = dict(k=k, j=j, ell0=ell0)
for aa in range(3):
    excl = (X0, X1, X2)[aa]
    r = np.array([x for x in range(m) if x not in excl], dtype=np.int64)
    C2 = r * (r - 1) // 2
    if aa == 0: phi = r * v0 + C2; th = p - v0 - r; w0 = a
    elif aa == 2: phi = r * v2 + C2; th = p - v2 - r; w0 = c
    else: phi = r * w1 - 2 * C2; th = p - 1 - v1c + 2 * r; w0 = P['d']
    xr = (w0 + phi) % p
    blk = d3[(2 - aa) * E:(3 - aa) * E].reshape(s, m)[::-1, ::-1]
    bad = 0; tot = 0
    CH = max(1, (1 << 21) // m)
    for i0 in range(0, s, CH):
        ii = np.arange(i0, min(s, i0 + CH), dtype=np.int64)[:, None]
        Y = (xr[None, :] + lam[aa] * ii) % p
        dig = Y + (Y >= th[None, :])
        tru = blk[i0:i0 + CH][:, r].astype(np.int64)
        bad += int((dig != tru).sum()); tot += tru.size
    out[f'third{aa}'] = (tot, bad)
for hh in range(2):
    excl = (Y0, Y1)[hh]
    r = np.array([x for x in range(m) if x not in excl], dtype=np.int64)
    blk = d2[(1 - hh) * E:(2 - hh) * E].reshape(s, m)[::-1, ::-1]
    y10 = (2 * P['z'] + (s - 1) * st + m - 1) % p
    bad = 0; tot = 0; dropped = 0
    CH = max(1, (1 << 21) // m)
    for i0 in range(0, s, CH):
        ii = np.arange(i0, min(s, i0 + CH), dtype=np.int64)[:, None]
        tru = blk[i0:i0 + CH][:, r].astype(np.int64)
        if hh == 0:
            X = (2 * P['h'] + ii * st + r[None, :]) % p
            dig = X + (X == p - 1); keep = np.ones_like(X, dtype=bool)
        else:
            X = (y10 - ii * st - r[None, :]) % p
            dig = X + 1; keep = X != 0
        dropped += int((~keep).sum())
        bad += int((dig != tru)[keep].sum()); tot += int(keep.sum())
    out[f'half{hh}'] = (tot, bad, dropped)
print(json.dumps(out), flush=True)
