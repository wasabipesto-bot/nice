# Monte Carlo: proportion of a < b^s (and of a = b-1 mod b^2) with the 2s low output digits distinct, vs model.
import random, sys
random.seed(28)
def ok(a, b, s):
    seen = set()
    x, y = a * a, a ** 3
    for _ in range(s):
        p, q = x % b, y % b
        if p in seen or q in seen or p == q: return False
        seen.add(p); seen.add(q); x //= b; y //= b
    return True
for b in [int(v) for v in sys.argv[1:]]:
    s = b // 5
    mod = 1.0
    for i in range(2 * s): mod *= (b - i) / b
    n = 60000
    S = b ** s
    full = sum(ok(random.randrange(S), b, s) for _ in range(n)) / n
    cls = sum(ok(b - 1 + b * b * random.randrange(b ** (s - 2)), b, s) for _ in range(n)) / n
    print(b, s, 'model=%.5f full=%.5f (ratio %.3f) class=%.5f (ratio %.3f)' % (mod, full, full / mod, cls, cls / mod))
