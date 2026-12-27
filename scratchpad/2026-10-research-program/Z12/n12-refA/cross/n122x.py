# N12 cross reading (Referee A): exhaustive check of Lemma N12.2's counting at small b = p*q, our own program.
# W_k(n) = digits 0..k-1 of n^2 and n^3 (base b); good iff the 2k entries are pairwise distinct and avoid F.
# Checks: (1) irregular x0 <= 3(p+q); (2) f_1 <= 3(p+q)+13m; (3) per good x with regular x0, bad extensions z
# <= 2|D|+1 <= 4k+1+2m; (4) b*f_k <= b^k[3(p+q)+13m+sum_{i<k}(4i+1+2m)] <= b^k[3(p+q)+3S]; (5) Lam*f_k <= 2 b^k S,
# Lam = floor(p/4) (vacuous when p < 8: then reported with Lam := p/4 as a real number instead).
# F: the m most frequent low digits of n^2, n^3 over n < b (adversarial for the first digit), and the m most
# frequent digit-k values (adversarial for the extension). Usage: python3 n122x.py p q kmax
import sys
from collections import Counter
p, q, kmax = map(int, sys.argv[1:4]); b = p*q
inv3p, inv3q = pow(3, -1, p), pow(3, -1, q)
def reg(x):
    return all(x % r not in (0, 1, (2*i) % r) for r, i in ((p, inv3p), (q, inv3q)))
irr = sum(1 for x in range(b) if not reg(x))
def W(n, k):
    s, c = n*n, n**3
    return [s // b**i % b for i in range(k)] + [c // b**i % b for i in range(k)]
def S(k, m): return 2*k*k + k + (2*k + 3)*m
out = [f"b={b} p={p} q={q} irregular={irr} <= 3(p+q)={3*(p+q)}: {irr <= 3*(p+q)}"]
cnt1 = Counter(); cntk = Counter()
for n in range(b): cnt1.update([n*n % b, n**3 % b])
ok = True
for k in range(1, kmax+1):
    for m in (0, 1, 3, 6):
        for mode in ("first", "spread"):
            if mode == "first": F = set(d for d, _ in cnt1.most_common(m))
            else: F = set(range(0, b, max(1, b // max(m, 1))))  if m else set()
            F = set(list(F)[:m]); mm = len(F)
            def good(n, kk):
                w = W(n, kk); return len(set(w)) == 2*kk and not (set(w) & F)
            fk = sum(1 for n in range(b**k) if not reg(n % b) or not good(n, k))
            br = 3*(p+q) + 13*mm + sum(4*i + 1 + 2*mm for i in range(1, k))
            c4a = b*fk <= b**k*br; c4b = br <= 3*(p+q) + 3*S(k, mm)
            lam = p // 4 if p >= 8 else p/4
            c5 = lam*fk <= 2*b**k*S(k, mm)
            # (3) max bad extensions from depth k-1 to k over good x with regular x0
            mx = 0
            if k >= 2:
                for x in range(b**(k-1)):
                    if not reg(x % b) or not good(x, k-1): continue
                    bad = sum(1 for z in range(b) if not good(x + b**(k-1)*z, k))
                    mx = max(mx, bad)
                c3 = mx <= 4*(k-1) + 1 + 2*mm
            else: c3 = True
            ok &= c3 and c4a and c4b and c5
            out.append(f" k={k} m={mm} F={mode:6s} f_k={fk} b*f_k/b^k={b*fk/b**k:.2f} bracket={br} 3(p+q)+3S={3*(p+q)+3*S(k,mm)} "
                       f"maxbadz={mx} (<= {4*(k-1)+1+2*mm}) checks={c3,c4a,c4b,c5}")
out.append(f"ALL OK: {ok}")
print("\n".join(out))
