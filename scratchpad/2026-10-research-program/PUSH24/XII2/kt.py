"""KT (kill test, hole (v)): c = m - 2 at the LOW end, m = 8P (M = m/4 = 2P, P prime), high digit a in the family
(a = 2r, r^3 = t mod 2M, t = +-1; t = +-2 is empty for M even) or, with --all, every a != c.  End-passing words
(u <= K(a), v = L - u <= J(m-2)), NO digit-sum filter.  From exact n^2, n^3 (big integers): values shared with the
forced low digits of c (n^2 and n^3 positions 2..v-3) by
  mirrored square segments S1' = [L+v, 2L), S2' = [max(2v, L), L+v), S3' = [v, min(2v, L))  (5 trimmed each side),
  and every segment of n^2 above v and of n^3 above v (exponent sets {0,v,2v,L,L+v,2L}, {0,v,2v,3v,L,L+v,L+2v,2L,2L+v,3L}).
Kill: a word with no mirrored-segment collision."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from xlib import J, K_fast, family, digits, is_prime
lo, hi = int(sys.argv[1]), int(sys.argv[2]); ALL = '--all' in sys.argv
words = nomirror = noany = 0; bases = 0; pairs = 0
for P in range(3, hi // 8 + 1):
    b = 8 * P + 1
    if b < lo or b > hi or not is_prime(P) or b % 5 == 1: continue
    bases += 1
    m = b - 1; M = m // 4; L = -(-b // 5); c = m - 2; Jc = J(b, c, L)
    cands = [(x, t, p) for x, t, p in family(b) if x != c] if not ALL else [(x, None, None) for x in range(1, m + 1) if x != c]
    for a, t, p in cands:
        if a == 0: continue
        need = L - Jc
        Ka = K_fast(b, a, L)
        if Ka < need: continue
        pairs += 1
        for u in range(max(1, need), min(Ka, L - 1) + 1):
            v = L - u
            n = a * ((b ** u - 1) // m) * b ** v + c * ((b ** v - 1) // m)
            d2 = digits(n * n, b, 2 * L); d3 = digits(n ** 3, b, 3 * L)
            forced = set(d2[2:v - 2]) | set(d3[2:v - 2])
            def seg(d, s, e):
                return set(d[s + 5:e - 5]) if e - 5 > s + 5 else set()
            mir = [seg(d2, L + v, 2 * L), seg(d2, max(2 * v, L), L + v), seg(d2, v, min(2 * v, L))]
            mc = [len(S & forced) for S in mir]
            e2 = sorted({0, v, 2 * v, L, L + v, 2 * L}); e3 = sorted({0, v, 2 * v, 3 * v, L, L + v, L + 2 * v, 2 * L, 2 * L + v, 3 * L})
            anyc = sum(len(seg(d2, e2[i], e2[i + 1]) & forced) for i in range(1, len(e2) - 1)) + \
                   sum(len(seg(d3, e3[i], e3[i + 1]) & forced) for i in range(1, len(e3) - 1))
            ds = (n * n * (n + 1) - m * (m + 1) // 2) % m == 0
            words += 1; nomirror += (sum(mc) == 0); noany += (anyc == 0)
            print(b, "P=%d" % P, "a=%d" % a, "t_a=%s" % t, "p_a%%2=%s" % (p % 2 if p is not None else '-'), "u=%d v=%d" % (u, v),
                  "u/m=%.3f" % (u / m), "mirrored(S1',S2',S3') vs forced low:", mc, "all-segments:", anyc,
                  "digitsum-ok" if ds else "digitsum-fails", "HIT" if sum(mc) else "NO-HIT", flush=True)
print("bases", bases, "end-passing (a, m-2) pairs", pairs, "words", words, "with no mirrored collision", nomirror, "with no collision in any segment", noany)
