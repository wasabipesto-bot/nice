"""Children counts of single nodes named in the report's section 4 (full arithmetic)."""
def ok(n, b, j):
    B = b ** j; s = n * n % B; c = s * n % B; d = []
    for _ in range(j):
        d += [s % b, c % b]; s //= b; c //= b
    return len(set(d)) == 2 * j
for b, r, i in [(12, 3, 1), (15, 10, 1), (15, 5, 1), (15, 12, 1), (20, 5, 1), (10, 82, 2), (16, 6, 1), (42, 35, 1), (20, 15, 1)]:
    surv = ok(r, b, i)
    ch = sum(ok(r + t * b ** i, b, i + 1) for t in range(b)) if surv else None
    print("b=%d r=%d depth %d: survives=%s children=%s (b-2i=%d)" % (b, r, i, surv, ch, b - 2 * i))
