import sys, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
# size_facts, coef ranges, passes_le, the unit claim, and cstar_scan (boundary for every k, full scan for small k)
import defs as D
bad = []
KM = int(sys.argv[1]); SCAN = int(sys.argv[2])
for k in range(1, KM + 1):
    b = 2 ** k; p = D.pp(k); m = D.mm(k); s = D.ss(k); E = D.EE(k); L = D.LL(k); U = k * b
    cs = D.cstar(k)
    if D.flagV(k, cs) != 0 or (cs > 0 and D.flagV(k, cs - 1) == 0): bad.append((k, 'cstar_scan boundary'))
    if k <= SCAN and any(D.flagV(k, c) == 0 for c in range(cs)): bad.append((k, 'cstar_scan full'))
    if k < 36 or k % 4 == 0: continue
    N1 = D.N1(k); Dd = D.DD(k)
    if not (m < b and L < b and E + 3 <= L and s >= 2 and m >= 2 and N1 + s * 3 * Dd * Dd < 2 ** (4 * k)):
        bad.append((k, 'size_facts'))
    if not (D.hh(k) < p and D.zz(k) < p and Dd < p): bad.append((k, 'HH<p'))
    for i in (0, 1, s - 1, s, s + 1):
        if not D.TT(k, i) < p: bad.append((k, 'TT<p', i))
    if not (m * (s - 1) + 2 <= b and k * m <= U and k * (L - 3) <= U and k * E <= U and 4 * k <= U
            and k * D.tnum(k) <= U and D.jj(k) <= U and cs.bit_length() <= U):
        bad.append((k, 'unit'))
    if not (k <= b and D.jj(k) <= b and D.tnum(k) <= b and cs <= b and m <= b and L - 3 <= b and s <= b):
        bad.append((k, 'passes_le'))
print('k <=', KM, 'full scan k <=', SCAN, 'bad:', bad[:10], len(bad))
