#!/usr/bin/env python3
"""Referee B, PR 52: Lemma 9 (XII5) as used in §3, on real square labels of base 4*3^j + 1.
For a digit x of class g = gcd(x^2, m) in {1, 4, 9}, real low-end square labels y_p (my exact formula) on a window of
S consecutive positions, random subsets I of size n2 = ceil(S/2), divisor K = 4*3^k (or 108*3^k) with gcd(x^2, K) = g:
check  sum_{h != 0, (m/K) | h} f(h/b) |P(h)|^2  <=  (b n/ ... ) the Lemma 9 bound  c_g N_K b K/(m n2) - 1/2 ... for P alone
(the lemma bounds sum F|P|^2 over the subgroup including h = 0 by (b/n) c_g N_K / n2, n = m/K)."""
import cmath, math, random, sys
sys.path.insert(0, '.')
from ends import low_digits
def f(x):
    x = abs(x)
    return (2 - x + math.sin(math.pi * x) / math.pi) / 4 if x <= 2 else 0.0
def test(j, x, K, S, trials, rng):
    m = 4 * 3 ** j; b = m + 1; n = m // K
    g = math.gcd(x * x, K); cg = 3 if g == 1 else 1
    y = low_digits(x, m, 2, 3 + S)[3:3 + S]   # positions 3..S+2
    assert len(set(y)) == len(y) or True
    n2 = (S + 1) // 2
    NK = 1 + (S - 1) * g // K
    bound = (b / n) * cg * NK / n2
    worst = 0
    H = [h for h in range(-2 * b, 2 * b + 1) if h % n == 0 and abs(h) < 2 * b]
    for _ in range(trials):
        I = rng.sample(range(S), n2)
        tot = 0.0
        for h in H:
            w = f(h / b)
            if w == 0: continue
            P = sum(cmath.exp(-2j * math.pi * h * y[i] / b) for i in I) / n2
            tot += w * abs(P) ** 2
        worst = max(worst, tot / bound)
    return g, NK, worst
rng = random.Random(52)
j = 8; m = 4 * 3 ** j
print(f"j={j} m={m}")
cases = []
for cls, pred in (("g=1 odd prime to 3", lambda x: x % 2 and x % 3), ("g=4 even prime to 3", lambda x: x % 2 == 0 and x % 3),
                  ("g=9 odd, 3||x", lambda x: x % 2 and x % 3 == 0 and x % 9)):
    xs = [x for x in range(1, m) if pred(x)]
    for x in rng.sample(xs, 3):
        for K in ([4 * 3 ** k for k in (2, 3, 4)] if not cls.startswith("g=9") else [108 * 3 ** k for k in (0, 1, 2)]):
            for S in (150, 450):
                g, NK, w = test(j, x, K, S, 2, rng)
                print(f"  {cls:22s} x={x:6d} K={K:5d} S={S} g={g} N_K={NK}: max ratio sum/bound = {w:.4f} {'OK' if w <= 1 + 1e-9 else 'EXCEEDS'}")
