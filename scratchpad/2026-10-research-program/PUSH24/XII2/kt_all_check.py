"""KT-all: same as kt.py --all but with the early-exit K test; every a != m-2 (1 <= a <= m) at the high end."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from xlib import J, K_fast, K_atleast, family, digits, is_prime
lo, hi = int(sys.argv[1]), int(sys.argv[2])
words = nomirror = 0; bases = 0; pairs = []
for P in range(3, hi // 8 + 1):
    b = 8 * P + 1
    if b < lo or b > hi or not is_prime(P) or b % 5 == 1: continue
    bases += 1; m = b - 1; L = -(-b // 5); c = m - 2; Jc = J(b, c, L); need = L - Jc
    fam = {x for x, t, p in family(b)}
    for a in range(1, m + 1):
        if a == c or not K_atleast(b, a, L, need): continue
        Ka = K_fast(b, a, L); pairs.append((b, a, a in fam))
        for u in range(need, min(Ka, L - 1) + 1):
            v = L - u
            n = a * ((b ** u - 1) // m) * b ** v + c * ((b ** v - 1) // m)
            d2 = digits(n * n, b, 2 * L); d3 = digits(n ** 3, b, 3 * L)
            forced = set(d2[2:v - 2]) | set(d3[2:v - 2])
            seg = lambda d, s, e: set(d[s + 5:e - 5]) if e - 5 > s + 5 else set()
            mc = [len(seg(d2, L + v, 2 * L) & forced), len(seg(d2, max(2 * v, L), L + v) & forced), len(seg(d2, v, min(2 * v, L)) & forced)]
            words += 1; nomirror += (sum(mc) == 0)
            if sum(mc) == 0: print("NO-HIT", b, a, u, v, flush=True)
print("bases", bases, "end-passing pairs (b, a, a in family):", pairs)
print("words", words, "with no mirrored collision", nomirror)
