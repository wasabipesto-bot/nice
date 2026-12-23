# Model comparison for the exterior-pattern counts in all_runs.txt (uniform model: b - L iid digits).
import sys, re
from math import comb, prod
def ff(x, r): return prod(range(x - r + 1, x + 1)) if r > 0 else 1
for line in open(sys.argv[1]):
    f = dict(re.findall(r'(\w+)=(\S+)', line)); b = int(f['b']); L = int(f['L']); ne = b - L; m = b // 2
    nums = list(map(int, re.findall(r'X0\.\.2_A=(\d+) (\d+) (\d+)', line)[0])); nA = int(f['nA'])
    if nA == 0: continue
    P0 = ff(b, ne) / b**ne
    P1 = b * comb(ne, 2) * ff(b - 1, ne - 2) / b**ne
    P2 = comb(b, 2) * (ff(ne, 4) // 4) * ff(b - 2, ne - 4) / b**ne
    out = "b=%2d nA=%10d  X0 %.2f  X1 %.2f  X2 %.2f" % (b, nA, nums[0] / (nA * P0), nums[1] / (nA * P1), nums[2] / (nA * P2))
    if b % 2 == 0:
        S0, S1, S2 = int(f['S0']), int(f['S1']), int(f['S2'])
        nu1 = comb(ne, 2) * ff(b - 3, ne - 2) / b**ne; nu2 = (ff(ne, 4) // 4) * ff(b - 4, ne - 4) / b**ne
        M0 = P0 * m * (m - 1) * L * (L - 1) / (b * (b - 1)); M1 = 2 * m * (m - 1) * nu1; M2 = m * (m - 1) * nu2
        out += "   | S0 %.2f (%d)  S1 %.2f (%d)  S2 %.2f (%d)" % (S0 / (nA * M0), S0, S1 / (nA * M1), S1, S2 / (nA * M2), S2)
    print(out)
