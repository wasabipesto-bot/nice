"""Cross-check bridge.c's word digits (mode `word ... dump`) against Python big integers on random words."""
import random, subprocess, sys
random.seed(int(sys.argv[1]) if len(sys.argv) > 1 else 1)
def digs(x, b, n):
    """exactly n base-b digits of x (low first), divide and conquer; asserts x < b^n"""
    if n <= 64:
        d = []
        for _ in range(n):
            x, r = divmod(x, b); d.append(r)
        assert x == 0
        return d
    k = n // 2
    hi, lo = divmod(x, b ** k)
    return digs(lo, b, k) + digs(hi, b, n - k)
bad = 0; N = 0
for trial in range(300):
    b = random.choice([random.randint(11, 300), random.randint(300, 5000), random.randint(5000, 60000)])
    L = -(-b // 5); m = b - 1
    a = random.randint(1, m); c = random.randint(0, m)
    if a == c: continue
    u = random.randint(1, L - 1); v = L - u
    n = sum(a * b ** (v + i) for i in range(u)) + sum(c * b ** i for i in range(v))
    out = subprocess.run(['./bridge', 'word', str(b), str(a), str(c), str(u), str(v), 'dump'], capture_output=True, text=True).stdout.split('\n')
    d2 = list(map(int, out[1].split())); d3 = list(map(int, out[2].split()))
    ok = d2 == digs(n * n, b, 2 * L) and d3 == digs(n ** 3, b, 3 * L) and out[0] in ('not', 'NICE')
    N += 1
    if not ok:
        bad += 1; print('MISMATCH', b, a, c, u, v, out[0])
print('words', N, 'mismatches', bad)
