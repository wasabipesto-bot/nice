# Independent checker: each line "W b ... digits" -> r = sum d_i b^i; the K=(b-1)/2 low digits of r^2 and r^3 must be 2K distinct values.
import sys
ok = bad = 0
for line in open(sys.argv[1]):
    f = line.split()
    if not f or f[0] != "W": continue
    b = int(f[1]); K = (b - 1) // 2; d = [int(x) for x in f[4].split(",")]
    assert all(2 <= p for p in [b]) and all(b % p for p in range(2, int(b**0.5) + 1)), "b not prime"
    r = sum(x * b**i for i, x in enumerate(d)); assert len(d) == K and all(0 <= x < b for x in d)
    digs = lambda n: [(n // b**i) % b for i in range(K)]
    D = digs(pow(r, 2, b**K)) + digs(pow(r, 3, b**K))
    if len(set(D)) == 2 * K: ok += 1
    else: bad += 1; print("FAIL", b)
print("verified", ok, "failed", bad)
