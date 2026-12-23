"""Does the author's T_i rule ((N_1 mod p)/3 - (i-1) D*^2) mod p explain the D difference? (referee diagnostic)"""
import sys
sys.path.insert(0, '.')
from my_member import setup, build_n, digit_list
for (k, j, s, a, c) in [(14, 2, 17, 180, 181), (18, 2, 225, 81555, 99030)]:
    P = setup(k, j, s, a, c)
    p, L = P['p'], P['L']
    for rule in ('text', 'code'):
        if rule == 'code':
            N1 = (P['l0'] - P['m'] * P['v0'] - P['beta'] - P['J'] - 6 * P['h'] * P['Dst']) % p
            D2 = P['Dst'] ** 2 % p
            for i in range(1, s):
                P['T'][i] = (N1 // 3 - (i - 1) * D2) % p
        n = build_n(P); n2 = n * n; n3 = n2 * n
        d2, d3 = digit_list(n2, k), digit_list(n3, k)
        D = len(set(d2) | set(d3)); ext = len(set(d2) | set(d3[:L]) | set(d3[2 * L:]))
        print(f"k={k} T rule {rule}: len sum {len(d2)+len(d3)} D={D} D/b={D/P['b']:.6f} ext={ext}")
