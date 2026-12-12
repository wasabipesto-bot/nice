"""T9 (turn-3 Lemma 5): a, c even and 4 | m => the digit-sum congruence n^2(n+1) = m(m+1)/2 (mod m) needs v2(m) odd >= 3 and
2 v2(n) = v2(m) - 1.  Check on every CAND line (words that passed the ends AND the digit-sum congruence): no CAND line with
a, c even, 4 | m may have v2(m) even, and n's 2-adic valuation must match."""
import sys
def v2(x):
    e = 0
    while x % 2 == 0: x //= 2; e += 1
    return e
tot = viol = 0; byv = {}
for l in open(sys.argv[1]):
    _, b, a, c, u, v = l.split(); b, a, c, u, v = map(int, (b, a, c, u, v)); m = b-1
    if m % 4 or a % 2 or c % 2: continue
    tot += 1; e = v2(m); byv[e] = byv.get(e, 0) + 1
    # v2(n): n = a R_u b^v + c R_v, b odd
    n = a*((b**u - 1)//m)*b**v + c*((b**v - 1)//m) if b < 2000 else None
    if e % 2 == 0 or (n is not None and 2*v2(n) != e - 1): viol += 1
print("CAND lines with a, c even and 4|m:", tot, "by v2(m):", dict(sorted(byv.items())), "violations:", viol)
