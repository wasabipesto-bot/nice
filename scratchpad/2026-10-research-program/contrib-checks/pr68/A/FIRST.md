# PR 68 referee A: before reading the proof (written 2026-12-18 ~05:33 UTC)

## Statement in my words
For every i with m = 7·2^i ≥ 2·10^17 (b = m + 1), and every pair of digits a ≠ c in [0, m], and every u, v ≥ 1 with
n = a·(b^v−1)/(b−1)·b^v... i.e. n = [a]^u[c]^v (u copies of a, then v of c; by [C12] u + v = ⌈b/5⌉), if n is nice
(n², n³ together use each base-b digit exactly once), then neither u ≥ m/10 with gcd(a², m) = 7 nor v ≥ m/10 with
gcd(c², m) = 7. gcd(x², m) = 7 means 7 | x, 2 ∤ x (since 4 | m for i ≥ 2).

## What would refute it
A nice two-run number at such m with a long run of a digit ≡ 0 mod 7, odd. Out of computational reach; locally,
a pair (x, y) at a real m = 7·2^i whose named collision positions show NO repeated digit.

## Small exact cases
- The digit windows (square addresses / cube positions) for x with 7 | x, odd, at m = 7·2^i, i = 10..30: compute the
  actual digits of n², n³ for the leading/trailing parts and test the claimed collisions.
- The "two sevens sum to m" claim: test pairs (x, y) both of gcd 7.
- Drift ±245/m = 5·49/m: check the middle cube segment formula.

## Where I expect weakness
- Cross-run comparison: a cube digit from the run of c compared with square digits from the run of a: windows must
  both be actual digits of n² and n³ (the low digits depend only on c-run mod b^v; high on a-run). Need both runs long
  enough, but only ONE run is assumed ≥ m/10; the other has length ≥ m/5 − u, could be short.
- Unit/gcd-4 partner exclusion "without lower-bar classification".
- "Drift enough for a full circuit": uniformity in i, rounding near the walls.
- Synthesis: some (class, shape) cell left open, or an input used at a different bar/threshold.
