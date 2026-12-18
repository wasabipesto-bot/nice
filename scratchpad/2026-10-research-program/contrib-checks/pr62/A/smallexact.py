"""Exact ends at small m by the definitions (b-adic and real expansions with big integers); lists (x, side) whose
window of length E has 2*E (low) / forced (high) distinct digits, using the SAME sub-windows as cert.c
(low: cube digits 0..E-1, square digits 2..E-1; high: square digits 2..E-3, cube digits 3..E-4), and also the
FULL [C12] windows (low: square digits 0..E-1; high: from z2+1, z3+1) to show the sub-window choice loses nothing."""
import sys
m = int(sys.argv[1]); b = m + 1; E = (888 * m + 9999) // 10000
J = E + 2
bJ = b**J
inv2 = pow(m * m, -1, bJ); inv3 = pow(m**3, -1, bJ)
res_sub, res_full = set(), set()
for x in range(1, m):
    X = x**3
    Ns = x * x * inv2 % bJ; Nc = (-X * inv3) % bJ
    ls = [(Ns // b**k) % b for k in range(E)]
    lc = [(Nc // b**k) % b for k in range(E)]
    if len(set(lc + ls[2:])) == len(lc) + len(ls) - 2: res_sub.add((x, 1))
    if len(set(lc + ls)) == 2 * E: res_full.add((x, 1))
    hs = [(b * (pow(b, j - 1, m * m) * x * x % (m * m))) // (m * m) for j in range(1, E)]   # digit j = hs[j-1]
    hc = [(b * (pow(b, j - 1, m**3) * X % m**3)) // m**3 for j in range(1, E)]
    sq = hs[1:E - 3]; cb = hc[2:E - 4]   # j in [2, E-3], [3, E-4]
    if len(set(sq + cb)) == len(sq) + len(cb): res_sub.add((x, 0))
    z2 = next(j for j in range(1, E) if hs[j - 1]) - 1; z3 = next(j for j in range(1, E) if hc[j - 1]) - 1
    sqf = hs[z2:E - 3]; cbf = hc[z3:E - 4]
    if len(set(sqf + cbf)) == len(sqf) + len(cbf): res_full.add((x, 0))
print('m', m, 'E', E, 'long (sub-windows)', len(res_sub), 'long (full windows)', len(res_full), 'full subset of sub:', res_full <= res_sub)
for x, s in sorted(res_sub): print('L', m, x, s)
