"""run2 v2 (b): verify c12x's test-predicate positives with Python big integers.
python3 -I predcheck.py PRED FILE [MAX]: every 'WT b a c u v NICE-by-test' line of FILE (up to MAX, evenly spaced)
must satisfy predicate PRED: 1 len(n^2)+len(n^3) = b; 2 digits of n^2 distinct; 3 length condition and digits of n^2 distinct."""
import sys
def digits(x, b):
    d = []
    while x: d.append(x % b); x //= b
    return d
pred = int(sys.argv[1]); lines = [l.split() for l in open(sys.argv[2]) if l.startswith("WT ")]
mx = int(sys.argv[3]) if len(sys.argv) > 3 else len(lines)
step = max(1, len(lines) // mx); sel = lines[::step][:mx]
bad = 0
for _, b, a, c, u, v, _t in sel:
    b, a, c, u, v = map(int, (b, a, c, u, v))
    n = a * (b**u - 1) // (b - 1) * b**v + c * (b**v - 1) // (b - 1)
    s, t = digits(n * n, b), digits(n ** 3, b)
    ok = {1: len(s) + len(t) == b, 2: len(set(s)) == len(s), 3: len(s) + len(t) == b and len(set(s)) == len(s)}[pred]
    bad += not ok
print("pred %d: %d flagged lines, %d checked with big integers, %d false" % (pred, len(lines), len(sel), bad))
# the real nice predicate at base 10 for 69 (u = v = 1, a = 6, c = 9)
n = 69; s, t = digits(n * n, 10), digits(n ** 3, 10)
print("69 in base 10: n^2 = %d, n^3 = %d, all ten digits once: %s" % (n * n, n ** 3, sorted(s + t) == list(range(10))))
