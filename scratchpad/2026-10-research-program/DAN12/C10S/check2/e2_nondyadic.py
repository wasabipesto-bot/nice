# Experiment 2: Lemma 6.2' (tau) and the derived bound (tau-line of 7.2').
# For non-dyadic r = a/q, q <= b^K: worst(r) := min over windows i..i+K (i >= K) of max ||b^j r||.
# Lemma claims worst(r) >= tau for tau = 1/(b+1) (hence 0.84/b). Falsified if some worst(r) < 1/(b+1).
import math, random
from fractions import Fraction

def nd(x_num, q):  # ||x_num/q|| as Fraction
    x = x_num % q
    return Fraction(min(x, q - x), q)

def worst(a, q, b, K):
    # sequence a*b^i mod q for i >= K is eventually periodic (pure periodic in the odd part after i>=K)
    seen = {}
    vals = []
    x = (a * pow(b, K, q)) % q
    i = K
    while x not in seen:
        seen[x] = i
        vals.append(x)
        x = (x * b) % q
        i += 1
    start = seen[x] - K
    cyc = vals[start:]
    seq = vals + cyc * (K + 2)  # enough to cover every window, incl. wrap
    best = None
    for s in range(len(vals)):
        m = max(min(seq[s + j], q - seq[s + j]) for j in range(K + 1))
        if best is None or m < best[0]:
            best = (m, s + K)
    return (Fraction(best[0], q), best[1])

def is_pow2(q): return q & (q - 1) == 0

random.seed(12345)
print("exhaustive: (b,K), #r, min worst(r), 1/(b+1), argmin, any < 1/(b+1)?, any < 0.84/b?")
for (b, K) in [(4, 1), (4, 2), (4, 3), (8, 1), (8, 2), (8, 3), (16, 1), (16, 2), (32, 1), (64, 1), (128, 1)]:
    cnt = 0; mn = None
    for q in range(3, b ** K + 1):
        if is_pow2(q): continue
        for a in range(1, q):
            if math.gcd(a, q) != 1: continue
            w, i = worst(a, q, b, K)
            cnt += 1
            if mn is None or w < mn[0]: mn = (w, Fraction(a, q), i)
    print(f"({b},{K}) n={cnt} min={float(mn[0]):.6g} 1/(b+1)={1/(b+1):.6g} arg={mn[1]} "
          f"fail_tau={mn[0] < Fraction(1, b+1)} fail_0.84/b={mn[0] < 0.84/b if b>=8 else 'n/a'}")

print("sampled (b,K): random non-dyadic r with q <= b^K, plus special r")
for (b, K) in [(32, 2), (64, 2), (64, 3), (128, 2), (256, 2), (1024, 2)]:
    mn = None
    specials = [Fraction(1, b + 1), Fraction(1, 3), Fraction(1, b - 1), Fraction(7, b - 1), Fraction((b - 2) // 2, b - 1),
                Fraction(1, b * b + 1), Fraction(1, 2 * (b + 1)), Fraction(5, 3 * b)]
    rs = list(specials)
    for _ in range(3000):
        q = random.randint(3, b ** K)
        if is_pow2(q): continue
        a = random.randint(1, q - 1)
        rs.append(Fraction(a, q))
    for r in rs:
        if r.denominator > b ** K or is_pow2(r.denominator): continue
        w, i = worst(r.numerator, r.denominator, b, K)
        if mn is None or w < mn[0]: mn = (w, r)
    print(f"({b},{K}) min worst={float(mn[0])*b:.6f}/b at r={mn[1]}  1/(b+1)={b/(b+1):.6f}/b  fail={mn[0] < Fraction(1, b+1)}")

print("slightly larger tau = 1.001/(b+1): counterexample r = 1/(b+1)?")
for b in (8, 64, 128, 1024):
    w, _ = worst(1, b + 1, b, 1)
    print(f"b={b}: worst(1/(b+1))*(b+1) = {float(w*(b+1))}, so tau=1.001/(b+1) fails: {w < Fraction(1001, 1000*(b+1))}")

print("derived bound (tau-line): 0.84/b - b^-5 - 1/(2(b-1)) >= 1/(3b) ?  value*b - 1/3")
for b in (64, 96, 127, 128, 256, 2 ** 20):
    v = Fraction(84, 100) - Fraction(1, b ** 4) - Fraction(b, 2 * (b - 1)) - Fraction(1, 3)
    print(f"b={b}: {float(v):+.6e} holds={v >= 0}")

# Direct test of the conclusion: for non-dyadic r, alpha = r + delta with |delta| b^i <= b^-5 on the window,
# theta = +-1/(2(b-1)): some i in each window has ||b^i alpha - theta|| >= 1/(3b). Worst over specials + random.
print("direct: min over r, windows, theta=+-w, delta sign of max_i ||b^i r + e - theta|| * b  (e = +-b^-5)")
for (b, K) in [(64, 1), (64, 2), (128, 1), (128, 2), (256, 2)]:
    mn = 1e9; arg = None
    rs = [Fraction(1, b + 1), Fraction(1, 3), Fraction(1, b - 1)]
    for _ in range(500):
        q = random.randint(3, b ** K)
        if is_pow2(q): continue
        rs.append(Fraction(random.randint(1, q - 1), q))
    for r in rs:
        a, q = r.numerator, r.denominator
        if q > b ** K or is_pow2(q): continue
        xs = [(a * pow(b, i, q)) % q / q for i in range(K, K + 3 * (K + 1) + 40)]
        for th in (1 / (2 * (b - 1)), -1 / (2 * (b - 1))):
            for e in (b ** -5, -b ** -5):
                for s in range(len(xs) - K):
                    m = max(abs(((x + e - th) + 0.5) % 1 - 0.5) for x in xs[s:s + K + 1])
                    if m * b < mn: mn, arg = m * b, (r, th, e, s)
    print(f"({b},{K}) min = {mn:.6f}  (need >= 0.333333)  at r={arg[0]}")
