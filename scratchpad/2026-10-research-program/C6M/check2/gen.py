# prints the argument line for cnt.c: k p E Gsq1 Gsq0 Gc2 Gc1 Gc0
# G_l are the residues of Lemma 2.1 (checker's own derivation from n = (alpha b^E + beta)/p):
#   square: G1 = alpha^2 (mod p^2), G0 = -beta^2 b^{-E} (mod p^2)
#   cube:   G2 = alpha^3, G1 = alpha^3 b^E + 3 alpha^2 beta, G0 = -beta^3 b^{-E} (mod p^3)
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from mine import par, nk
for k in map(int, sys.argv[1:]):
    P = par(k); p, b, E = P['p'], P['b'], P['E']
    al = 1 + p * P['H']; be = -1 + p * P['tau']
    p2, p3 = p * p, p ** 3
    if k <= 19:   # sanity: n = (alpha b^E + beta)/p exactly
        assert (al * b ** E + be) == p * nk(P)
    bE2, bE3 = pow(b, E, p2), pow(b, E, p3)
    Gs1 = al * al % p2
    Gs0 = (-be * be * pow(bE2, -1, p2)) % p2
    Gc2 = al ** 3 % p3
    Gc1 = (al ** 3 * bE3 + 3 * al * al * be) % p3
    Gc0 = (-be ** 3 * pow(bE3, -1, p3)) % p3
    print(k, p, E, Gs1, Gs0, Gc2, Gc1, Gc0)
