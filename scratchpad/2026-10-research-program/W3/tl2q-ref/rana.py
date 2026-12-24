"""Referee tl2q-ref: exact-rational analysis of rc.c outputs.  Usage: python3 -I rana.py file b [jmax]"""
import sys
from fractions import Fraction as F

fn, b = sys.argv[1], int(sys.argv[2])
jmax = int(sys.argv[3]) if len(sys.argv) > 3 else 99
q = b // 2
D = {}
for line in open(fn):
    p = line.split()
    if p[0] == 'D':
        D[int(p[1])] = list(map(int, p[2:]))
    elif p[0] == 'TWIN':
        print(line.strip())
K = max(D)


def M(k):
    num = 1
    for i in range(2 * k):
        num *= (b - i)
    return F(num, b ** k)


print(f"b={b} K={K}")
for k in range(1, K + 1):
    T, U, E = D[k][:3]
    assert T == U + E
    Mk = M(k)
    print(f"k={k:2d} T={T} U={U} E={E} T/M={float(T / Mk):.5f} unit={float(U / (Mk / 2)):.4f} even={float(E / (Mk / 2)):.4f}")
for j in range(1, K):
    T, U, E, SAu, SAe, CHu, CHe = D[j]
    assert CHu + CHe == D[j + 1][0], (j, CHu + CHe, D[j + 1][0])
    if j > jmax:
        continue
    m = F((b - 2 * j) * (b - 2 * j - 1), b)
    SA = F(SAu + SAe, q)
    Par = SA - m * T
    Off = (CHu + CHe) - SA
    eta = Par / (m * T)
    eps = (Par + Off) / (m * T)
    print(f"j={j} m_j={m} Par_j={Par} Off_j={Off}  check T_(j+1)=m T+Par+Off: {m * T + Par + Off == D[j + 1][0]}")
    print(f"     eta_j1={float(eta):+.6f} eps_j={float(eps):+.6f}")
    for name, cnt, sa, ch in (("unit", U, SAu, CHu), ("even", E, SAe, CHe)):
        if cnt == 0:
            continue
        mod = m * cnt
        print(f"     {name}: act/model={float(ch / mod):.5f} parity={float((F(sa, q) - mod) / mod):+.5f} offset={float((ch - F(sa, q)) / mod):+.5f}")
