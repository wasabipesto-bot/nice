"""t1: the advisor's concrete prediction (turn 1, section 7): m = 2^8 7^4, x = (2m+1)/3, D = 256, M = 2401, j = 54, t = 13824.
For every translate a in [-1000, 1000], at least one of the pairs (k, k+t), k = 1486 + (a+i)*2401, i = 0,1,2, has equal
cube digits C(k) = floor(b*{Phi(k)}).  Exact integers.  Also: the true longest collision-free cube run around there."""
m = 614656; b = m + 1; x = (2 * m + 1) // 3; X = x ** 3; den = m ** 3
assert 3 * x == 2 * m + 1
def C(k):
    num = X * ((k * (k - 1) // 2) * m * m + k * m + 1)
    return b * (num % den) // den
fail = []; hits = [0, 0, 0]
for a in range(-1000, 1001):
    ks = [1486 + (a + i) * 2401 for i in range(3)]
    eq = [C(k) == C(k + 13824) for k in ks]
    if not any(eq): fail.append(a)
    for i in range(3): hits[i] += eq[i]
print('translates tested 2001, failures', len(fail), fail[:10], 'collisions by index', hits)
# low/high end cube runs of this digit: J-type run from k=-1 downward, K-type from k=0 upward (cube digits only)
def run(start, step, cap=40000):
    seen = {}; k = start; n = 0
    while n < cap:
        d = C(k)
        if d in seen: return n
        seen[d] = 1; n += 1; k += step
    return n
print('cube-only run from k=-1 down:', run(-1, -1), ' from k=0 up:', run(0, 1), ' bound claimed 21027')
