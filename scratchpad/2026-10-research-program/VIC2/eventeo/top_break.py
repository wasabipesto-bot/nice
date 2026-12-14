"""Top rows of a g7 tsv: cube loss lambda and S&C deficit vs independence (orbit model). usage: top_break.py k e tsv nrows"""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import *
k, e = int(sys.argv[1]), int(sys.argv[2]); fn = sys.argv[3]; nr = int(sys.argv[4])
b = 1 << k; L = L_of(b); p = b - 1; p2 = p * p; p3 = p2 * p; E = L - 1 - e; g = E - 10
bE2 = pow(b, E, p2); bE3 = pow(b, E, p3); b2E3 = pow(b, 2 * E, p3)
def orbit(xi, M):
    out = []; x = xi
    for _ in range(g): out.append(b * x // M); x = x * b % M
    return out
rows = [tuple(map(int, l.split())) for l in open(fn)][:nr]
for sc, H, t in rows:
    a = H * p + 1; beta = p * t - 1
    C = set(orbit((a**3 * b2E3 + 3*a*a*beta*bE3 + 3*a*beta*beta) % p3, p3)) | set(orbit((a**3*bE3 + 3*a*a*beta) % p3, p3)) | set(orbit(a**3 % p3, p3))
    S = set(orbit(a*a % p2, p2)) | set(orbit((a*a*bE2 + 2*a*beta) % p2, p2))
    lam = 1 - len(C) / (3 * g); ind = len(S) * len(C) / b
    print(f"{sc/b:.4f} |S|/2g={len(S)/(2*g):.3f} lambda={lam:.4f} S&C={len(S&C)} indep={ind:.0f} deficit/b={(ind-len(S&C))/b:+.4f}")
