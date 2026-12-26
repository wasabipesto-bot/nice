# PR 168 (short-windows), referee B: the statement before the proof

Written before reading the proof (only the theorem statement, NOTES lines 1-30, was read).

## The statement, every quantifier

For all integers 2 <= b <= 209 and s >= 1, with B = b^s: for all finite X subset of [B, bB) and Y subset of [0, B)
with n = |Y| >= 2 and m = |X| (m >= 1 implicit), if for every y in Y the window
w(x, y) = floor((xB + y)^3 / (bB^2)) mod B takes one value on X, then m*n <= 1000 * b^(1/3) * B.

This is our (W*) at e = 1 (U = b^(s+1) = bB, x in [U/b, U), N = BU = bB^2, window = floor(n^3/N) mod B), with no
fibre hypothesis and no carry/no-carry split. Equivalent form: for each y, the numbers (xB + y)^3 / (bB^3) mod 1,
x in X, lie in one half-open arc [k/B, (k+1)/B) of the circle.

## Where it is empty

Trivially m <= (b-1)B and n <= B. The claim is empty when (b-1)*B <= 1000*b^(1/3):
s = 1: b <= 63; s = 2: b <= 13; s = 3: b <= 6; s = 4: b <= 4 (3*81 = 243 <= 1260 at b = 3; b = 4: 3*256 = 768 <= 1587
yes; b = 5: 4*625 = 2500 > 1710 no); s = 5: b <= 3 (b = 3: 2*243 = 486 <= 1442; b = 4: 3*1024 > 1587); larger s:
only b = 2 up to 2^s <= 1260, s <= 10. Everywhere else it has content, but known extremal no-carry rectangles reach
only about 18.72 b^(s+1/3) (Theorem T*), so exact data will sit far below 1000 b^(1/3) B and cannot refute the
constant; it can refute intermediate lemmas (pair counts, triples, the gcd of the selector) and it can show the
shape m*n / (b^(1/3) B).

## What would refute it

A (W*) rectangle with n >= 2 and m*n > 1000 b^(1/3) B at some b <= 209. Most plausible place: s = 1 at b in
64..209 (where the bound 1000 b^(4/3) is closest to the trivial b^3), or structured separated families at 3 | b.

## Small exact cases I will compute (own code, from the definition only)

- Exact max of m*n over all (W*) rectangles with m, n >= 2 at s = 1 for every b <= 209 (and every s = 2 b in reach,
  s = 3 small b): m(Y) for |Y| = 2 by pair classes, |Y| = 2 bound for m-large regime; m = 2 bound n = max pair
  agreement; general closed rectangles via closure enumeration where feasible.
- Then each intermediate lemma of the proof that has finite instances, with a mutant of each constant.

## Where I expect a proof of this shape to be weakest

1. The hand-over to C4.21 for s >= 8: C4.21 gives 1000*(32/S)*F with S <= 32 only once B >= S^12 b^(19/3);
   with F = 3/2 (three prime factors, b = 30, 42, ...) it never gives 1000, and at S = 32 the threshold
   B >= 2^60 b^(19/3) is far above s = 8 for b <= 209. So for most (b, s) with s >= 8 the contribution needs its
   own argument; check exactly which constant/threshold is used.
2. Small s (1, 2, 3) at every b <= 209: an analytic estimate with explicit constants is usually loose at short
   blocks; is anything left to a finite check, and was it run?
3. Gcd/selector arithmetic at bases with three prime factors (and the prime 3, which divides the coefficient 3).
