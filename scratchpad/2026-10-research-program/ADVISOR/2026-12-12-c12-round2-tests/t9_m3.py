"""T9 (round-2 turn-2 Section 3.1): is x = m - 3 dead at b > 100,001?  At bases b = 9*2^s + 1 (Type II core) compute the true
J(m-3), K(m-3) with M = m/9, and the advisor's predicted collision index k = +-floor(sqrt(M/3)) (z(k) in (0.4M, 0.6M))."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import J, K
from math import isqrt
for s in map(int, sys.argv[1:]):
    b = 9*2**s + 1; m = b-1; M = m//9; L = -(-b//5); x = m-3
    if b % 5 == 1: print(b, "b = 1 mod 5, skip"); continue
    j, kk = J(b, x, L), K(b, x, L)
    k = isqrt(M//3); z = ((-3*k*k + 9*k)//2 - 1) % M
    print(f"s={s} b={b} M={M} L={L}: J(m-3)={j} ({j/M:.4f} M), K(m-3)={kk} ({kk/M:.4f} M); advisor's k={k}, z(k)/M={z/M:.3f}", flush=True)
