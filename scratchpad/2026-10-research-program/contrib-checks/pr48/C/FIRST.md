# PR 48, referee C: first notes

(Order note: the statement and proof are in one file, PROOF.md, which I read once in full before writing this;
the plan below was fixed before any re-derivation or computation.)

## Statement in my own words
For every e >= 19 (written part; e = 16, 17, 18 by a computed part I do not re-run), with m = 3^e, b = m + 1,
L = ceil(b/5): there are NO digits a, c (1 <= a <= m, 0 <= c <= m, a != c) and NO split u + v = L, u, v >= 1
(both orientations u >= v and u < v), such that n = [a]^u [c]^v has n^2 and n^3 together using each of the b digits
exactly once.

## What would refute it
One explicit (e >= 19, a, c, u) with n nice; or a step of the reduction that fails at some digit class, notably the
g = 9 digits x = 3A whose low end can be long (x = 2m/3 +- 3, J = m/9 + 1).

## Small exact cases
- e = 2 (b = 10): 69 = [6][9] is nice: a sanity hit for any exhaustive search (all digits divisible by 3!).
- Full exhaustive search over all (a, c, u) at small e (e <= 5), pruned by own end lengths at e = 6 .. 9.
- Positive controls J(2m/3 +- 3) = m/9 + 1 by b-adic long division, e = 7 .. 12.
- The §4 table and S, the §5 local test mod 243 directly (no reduction to 81).
- Middle-segment cube digits against big integers at e = 7, 8 (form (2), 27 | linear coefficient).
- The digit-sum mismatch mod 9 and the square period m/27 on real words.

## Where a proof of this shape is weakest
1. Invertibility after dividing the centre condition (no prime modulus): needs 3 does not divide t exactly.
2. Gauss-sum moduli r = powers of 3: Lemma 7 |c_t| = r^(-1/2) must hold for odd prime powers (it does for any r,
   gcd(a, r) = 1); check the r = 1 frequencies h = jm/27 with j NOT prime to 3 (where the long-end resonance sits).
3. The tightest numeric inequality at e = 19 (the second test's recovered |t'| ~ 3.7e5 times 7.1*27*16).
4. Every use of "end < E" must be for units only; non-units only get m/9 + 4.
