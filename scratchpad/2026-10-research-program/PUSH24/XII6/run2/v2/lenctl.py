"""run2 v2: length controls for selftest.  For bases 102..105 (need 3, 2, 1, 0) and 100,665, find words
n = [a]^u [c]^v covering every (z2, z3) = (2L - len n^2, 3L - len n^3) that occurs, with Python big integers.
Prints C lines: b a c v len2 len3 lengthpred(0/1)."""
def ndig(x, b):
    k = 0
    while x: x //= b; k += 1
    return k
out = []
for b, alist in ((102, range(1, 102)), (103, range(1, 103)), (104, range(1, 104)), (105, range(1, 105)), (100665, (1, 2, 3, 50, 300, 1000, 5000, 47000, 100664))):
    L = (b + 3) // 5; seen = {}
    for a in alist:
        for c in (0, 1, b - 2):
            if c == a: continue
            v = L // 2; u = L - v
            n = a * (b**u - 1) // (b - 1) * b**v + c * (b**v - 1) // (b - 1)
            l2, l3 = ndig(n * n, b), ndig(n ** 3, b)
            key = (2 * L - l2, 3 * L - l3)
            if key not in seen: seen[key] = (b, a, c, v, l2, l3, int(l2 + l3 == b))
    for k in sorted(seen): out.append(seen[k])
for r in out: print("C %d %d %d %d %d %d %d" % r)
