"""T11: J and K separately (in units of M = m/9) for the long g = 9 digits of the Type II and III cores, plus all family
digits with J or K >= 0.5 M, at the given bases."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import J, K
from t8_g9_M9 import family
for b in map(int, sys.argv[1:]):
    m = b-1; M = m//9; L = -(-b//5); rows = []
    for x, t, h in family(b):
        j, k = J(b, x, L), K(b, x, L)
        if max(j, k) >= 0.5*M: rows.append((x, t, h, round(j/M, 3), round(k/M, 3)))
    print(f"b={b} M={M} L/M={L/M:.3f}: (x, t, h, J/M, K/M) = {rows}", flush=True)
