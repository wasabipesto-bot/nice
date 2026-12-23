"""Z-B1: exhaustive checks, at small prime powers q = p^t (p = 2, 3, 5, 7), of two prime-power lemmas of the paper
that the Lean proof (b = 2^s only) does not cover for odd p.
 (S3) Section 3: for (u, v) primitive mod q, #{a mod q : 2ua + 3va^2 = 0 mod q} <= sqrt(12 q).
 (S4) Section 4: for (u, v) primitive mod q, |mean_a e((2ua + 3va^2)/q)|^2 <= 12/q (q = 1 included trivially).
Also the Section 9.1 root counts: #{y mod p^h : y^r = 1} <= 4 for r = 2, 3."""
import cmath
import math

worst3 = 0.0
worst4 = 0.0
fails = 0
cases = 0
for p in (2, 3, 5, 7):
    t = 1
    while p ** t <= 128:
        q = p ** t
        tw = [cmath.exp(2j * math.pi * k / q) for k in range(q)]
        for u in range(q):
            for v in range(q):
                if math.gcd(math.gcd(u, v), q) != 1:
                    continue
                cases += 1
                vals = [(2 * u * a + 3 * v * a * a) % q for a in range(q)]
                z = vals.count(0)
                r3 = z / math.sqrt(12 * q)
                s = abs(sum(tw[x] for x in vals)) / q
                r4 = s * s / (12 / q)
                worst3 = max(worst3, r3)
                worst4 = max(worst4, r4)
                if r3 > 1 + 1e-12 or r4 > 1 + 1e-9:
                    fails += 1
        t += 1
print(f"S3/S4 primitive (u,v), q = p^t <= 128, p in 2,3,5,7: {cases} cases, failures {fails}; "
      f"max zeros/sqrt(12q) = {worst3:.4f}, max |mean|^2/(12/q) = {worst4:.4f}")

bad = 0
for p in (2, 3, 5, 7):
    for h in range(1, 9):
        q = p ** h
        if q > 10 ** 5:
            break
        for r in (2, 3):
            n = sum(1 for y in range(q) if pow(y, r, q) == 1)
            if n > 4:
                bad += 1
                print("root count", p, h, r, n)
print("Section 9.1 root counts y^r = 1 mod p^h (r = 2, 3; p^h <= 1e5):", "all <= 4" if bad == 0 else f"{bad} exceed 4")
