# FIRST.md (referee A, pull request 346), written before reading the contributed proof

## The recorded sentences (C4.38 §2.3, lines 173 to 235 of `full-heads/NOTES.md`)

Fixed j >= 1 independent of b; a level-j long parent J with fast index A = floor(b^j F); the level j+1 fast units
inside J have indices bA + r, r in a sub-interval of {0, ..., b-1}; weights w_r in [0,1], the same for all parents;
m = b^(j+1); phases m g((bA+r)/m) mod 1, g(u) = u^(3/2) or u^(2/3). Claim: for every such w, for all but o(b^j)
long parents (the exceptional set may depend on w), for every interval of the circle, the weighted count is
length times weight sum plus o(b). Quantifier order: b -> infinity, w fixed, then exceptions, then the interval.

The record's route: (3) a mean square over the slope alpha in [0,1] of max over index intervals J' of
|sum_{r in J'} w_r e(h alpha r)|, pushed forward to t; then for t in J the actual phase minus alpha(t) r has
variation O(1) (mean value theorem; curvature error of order one at j = 1), summation by parts; then Fejer /
bracketing for the intervals.

## The offered statement (as the assignment reads the notes; to be set beside the Lean)

`pair`: for reals b, B > 0, m = bB, h != 0, q in {3/2, 2/3}, 0 <= r < s <= b, 32|h|(s-r) <= B, B/8 <= A,
A + n <= B:
|sum_{j<n} e(h m ((b(A+j)+s)/m)^q) conj e(h m ((b(A+j)+r)/m)^q)| <= 10B/(pi |h| (s-r)).

Quantifiers: all reals, n a natural, no exceptional set. It is a correlation of two digit columns r, s ALONG the
parents A+j (a sum over parents, not over digits inside one parent): it is the input a large-sieve / Gram-sum
argument over parents would need, i.e. a bound for the off-diagonal terms of
sum_j |sum_r w_r e(h phase(A+j, r))|^2.

## What would refute it; tests

- A single (b, B, h, q, r, s, A, n) in range with the sum above the bound (exactly computable to certified
  precision with mpmath-free interval-ish arithmetic via Python's decimal at high precision).
- Arguments (b(A+j)+r)/(bB) must lie where g'' is bounded: with A >= B/8 and A+n <= B, (A+j)/B in [1/8, 1),
  plus r/(bB) <= 1/B; upper end (b(A+n-1)+s)/(bB) <= (A+n-1)/B + 1/B <= 1. OK in [1/8, 1].
- Derivative of the phase difference in j: h b [g'(y) - g'(x)], y - x = (s-r)/(bB), so h (s-r)/B g''(xi) in
  [z/5, 16z]-ish with z = |h|(s-r)/B; needs to stay in a strip [delta, 1-delta] modulo 1: requires
  16z <= 1 - z/5; Kuzmin-Landau then gives about 2/(pi delta) = 10B/(pi|h|(s-r)) with delta = z/5.
- Small tests: n = 0, 1; r = 0, s = b; B = 8A; h negative and non-integer; q both values; B/b large and small.

## Where I expect a proof of this shape to be weakest

- g'' bounds on [1/8, 1] for x^(2/3) (g'' = -(2/9)x^(-4/3): at 1/8, (2/9)*16 = 32/9 ~ 3.56; at 1, 2/9 ~ 0.222 >= 1/5)
  and for x^(3/2) (g'' = (3/4)x^(-1/2): at 1/8, (3/4)*sqrt 8 ~ 2.12; at 1, 3/4). So 1/5 <= |g''| <= 16 holds with room.
- The strip for the Kuzmin-Landau bound modulo one, the sign (h < 0 or q = 2/3 makes the derivative negative:
  the strip must be taken around 0 from below or the conjugate used).
- Monotonicity of the differences from the sign of g''' (g'' antitone).
- What it does NOT give towards §2.3: no sum over digits, no weights, no mask, no exception count, no interval of
  phases; the record's j = 1 case (B = b) is in range only if 32|h|(s-r) <= b, i.e. s - r <= b/(32|h|): short
  digit separations only. Digit pairs with s - r > B/(32|h|) are not covered.
