# Referee B, pull request 374: FIRST (written 2027-01-02 12:02 UTC, before reading any proof in the four modules)

Read before this file: C4.38 §2 (full-heads NOTES lines 79-278), the entries C4.114 and C4.120, the imported
definitions (`Span`, `digit`, `Fits`, `Inside`, `rise`, `height`, `slope`, `depth`, `Cell`, `Row`, `Portion`,
`localSlope`, `pool`, `first`, `second`, `start`, `units`, `block`, `other`, `clean`), the assignment's paragraph on
374, and (unavoidably, one `cat`) the notes' Results and Argument sections. No line of `SG*.lean` read yet.

## What the record's text asks for

C4.38 §2.4, second paragraph: "For within-pair repeats, omit parents meeting |t - 2/3| <= b^(-1/2), numbering
O(1 + b^(j-1/2)) ... Elsewhere |(t^2 - t^3)'| >> b^(-1/2) ... at most O(sqrt b) long children are lost." The Lean
chain replaced this (C4.119) by the K-condition K(a + 16/B) <= K - 1 on the slope a at lo of the portion: at most
K repeats. So what the chain needs is: a set of starting nodes, paid for once at level one, on which the slope
stays at most 1 - c for a fixed c > 0 at EVERY later depth, so that one fixed K (here 1000) serves every level.
The record's shrinking strip is then replaced by a fixed strip; the record's constant 0.005b per parent is
unaffected (it is C4.119's), only the first-level count pays.

## My own derivation (coordinates of the imported definitions)

Fast coordinate x at scale B: x/B = t^2 (q = 3/2, square fast, t in [1/2, 2/3]) or t^3 (q = 2/3, cube fast,
t in [2/3, 199/200]). slope q (x/B) = 3t/2 resp. 2/(3t). With L = (2/3 - 1/1000)^2, R = (2/3 + 1/1000)^3:
- x/B <= L gives slope <= (3/2)(2/3 - 1/1000) = 1997/2000; x/B >= R gives slope <= 2/(2 + 3/1000) = 2000/2003.
- K = 1000 condition: 1000(a + 16/B) <= 999. With a <= 2000/2003 it holds iff 16000/B <= 997/2003, i.e.
  B >= 32,144.43...; with a <= 1997/2000 iff B >= 32,000. So B >= 100,000 has room; B >= 10000 would NOT suffice.
- Trim rule on the whole closed fast unit [P, P+1]: square side P + 1 <= BL, cube side BR <= P. Then every point
  of the unit, in particular lo of any portion inside it, has the slope bound.
- Propagation under the child update P -> bP + i, Q -> bQ + s with 0 <= i, s < b, B -> bB: B/8 <= P gives
  bB/8 <= bP + i; P + 1 <= B gives bP + i + 1 <= b(P+1) <= bB; the same for Q; P + 1 <= BL gives
  bP + i + 1 <= bBL; BR <= P gives bBR <= bP + i. Pure integer arithmetic; needs only i < b and s < b.
- Cost at level one (pool of C4.114, fast label = unit index k, a natural number; square side k in
  [ceil(b/4), floor(4b/9)), cube side k in [ceil(8b/27), floor((199/200)^3 b))): the discarded elements are
  (a) square side with k + 1 > bL, k <= 4b/9 - 1: injective square labels in an integer interval of real width
      about b(4/9 - L) = b(1/750 - 1/10^6);
  (b) cube side with k < bR, k >= 8b/27: injective cube labels, real width b(R - 8/27) = b(1/750 + 1/500000 +
      1/10^9);
  (c) square-side cube label (the slow label) below b/8: that label is floor(height at lo) >= floor(b/8), so
      only the value floor(b/8) when 8 does not divide b: at most one element by cube-label injectivity.
  No strip for the square label's lower bound (square label > cube label >= b/8 by C4.114 `digits`, or directly
  k >= b/4); no upper strip (square label < b from `digits`, needs b integral to give +1 <= b; cube label <
  square label). Cube-fast side cube label >= 8b/27 > b/8: (c) empty there.
  Integer points in [x, y] number at most y - x + 1; total loss <= b(2/750 + ...) + small constant, about
  0.0026673b + 6 to 9, which is <= b/200 from b of about 4000. Then #seeds >= 0.015b - b/200 = b/100.

## What would refute it / what to test

- A point of a retained unit with slope > 1997/2000 (square) or > 2000/2003 (cube): test exactly at the unit ends,
  at integral cutoffs BL or BR integral (ties), and at B non-integral.
- A discarded pool element not in one of the three strips (the b/8 strip when 8 does not divide b; a unit whose
  fast label is not k); a strip count above its width + 2 at integral or fractional ends.
- A child label pair (bP + i, bQ + s), i, s < b, leaving [B'/8, B'] or the side condition at B' = bB.
- Seeds needing b integral: square label + 1 <= b on the cube side.
- Controls: untrimmed units near 2/3 where the 1000-condition fails.

## Where I expect a formal statement of this shape to be weakest

1. Whether the guard's slope bound is on the whole CLOSED unit or only at lo, and whether `gap1000` is stated for
   the slope `localSlope` that `branching` uses (it must be slope q (w.lo/B) with w.lo in [P, P+1]).
2. Whether `Guard` really carries P + 1 <= B (not P <= B) and B/8 <= Q for the slow label (needed by `Row`).
3. Whether `cost` uses the fast label = unit index k (C4.114 speaks of digits of spans) and counts strips with
   natural-number floors where a real endpoint could be negative or the floor of a difference is off by one.
4. Whether `start_seeds` delivers `Portion q B P Q w` with the Q that `branching` indexes by, and w the span of
   C4.114 (the fast span on either side: `sq` on inl, `cb` on inr).
5. What is NOT delivered: a count of exceptional rows, the history bound, the lower count at later depths (376,
   378); the b/8 boundary of C4.116's Row at later scales (covered by propagation if Guard carries it).
