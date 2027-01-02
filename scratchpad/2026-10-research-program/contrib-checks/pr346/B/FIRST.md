# FIRST.md (referee B, pull request 346): written from the record and the printed statement only, before any proof

## What the record asks for (C4.38 §2.3, `contrib/lumen/full-heads/NOTES.md`)

Fixed j >= 1 independent of b; m = b^(j+1); a level-j parent has fast index A = floor(b^j F) (an integer), its
children are the indices bA + r with r in a subinterval of {0, ..., b-1} (integers); weights w_r in [0, 1] fixed
for all parents before the exceptional set is chosen. Claim: for all but o(b^j) long parents, for EVERY interval
of the circle, the weighted count of the phases m g((bA + r)/m) mod 1 in it is length x (weight sum) + o(b);
uniform in w; the same in slow units (g replaced by its inverse). g = S o F^(-1): u^(3/2) (left piece, u = t^2 in
[1/4, 4/9]) or u^(2/3) (right piece, u = t^3 in [8/27, 0.985]); slow units: the inverses, on [1/8, 8/27] and
[4/9, 0.99]. All these coordinates lie in [1/8, 1]. The record's route: (3), a mean square over the slope alpha for
LINEAR phases h alpha r, then the curvature error O(1) by summation by parts (order one at j = 1), then Chebyshev,
then Fejér bracketing. Implied constants there depend on h, the tolerance, j; b -> infinity.

## What a pair-correlation statement must give to replace part of it

Expanding the mean square over parents, sum_A |sum_r w_r e(h phi_A(r))|^2 = sum_{r,s} w_r w_s C(r, s) with
C(r, s) = sum_A e(h(phi_A(s) - phi_A(r))). A useful statement bounds C(r, s) for ALL pairs r != s (or for all but a
negligible set), by o(number of parents) on average over the pairs, uniformly in the integer parents along the
long range, at j = 1 included. Only short separations (s - r <= B/(32|h|)) are in the printed statement, so I
expect it to give LESS than §2.3 on its own: the long separations, the weights, the exceptional set, the
intervals, the slow-unit version and the count of long parents are outside it.

## The printed statement, in my words (`pair`, with `Span b B |h| r s A n`)

For all reals b > 0, B > 0, h with |h| > 0, r, s with 0 <= r < s <= b, 32|h|(s - r) <= B, A with B/8 <= A, and
every natural n with A + n <= B, and q = 3/2 or q = 2/3 (real rpow), with m = bB:
|sum_{j<n} e(hm((b(A+j)+s)/m)^q) conj e(hm((b(A+j)+r)/m)^q)| <= 10B/(pi |h| (s - r)).

My own derivation: x_j = (b(A+j)+r)/m, y_j = x_j + (s-r)/m, both in [1/8, 1] for j < n (upper end: A+j <= B-1 and
s <= b). D(t) = hm(g(y_t) - g(x_t)); D'(t) = hb(g'(y) - g'(x)) = z_h g''(xi), z_h = h(s-r)/B, |z_h| <= 1/32.
|g''| on [1/8, 1]: for 3/2, (3/4)x^(-1/2) in [3/4, 3/sqrt2]; for 2/3, (2/9)x^(-4/3) in [2/9, 32/9]. So in the
notes' constants [1/5, 16] with room. g'' monotone, so the differences D(j+1) - D(j) are monotone; they lie in
[z/5, 16z] (z = |h|(s-r)/B) for h > 0, in its negative for h < 0; with delta = z/5 the strip [delta, 1 - delta]
holds when 16z <= 1 - z/5, i.e. z <= 5/81; Kuzmin-Landau (C4.72, cot(pi delta/2) <= 2/(pi delta)) gives
10/(pi z) = 10B/(pi|h|(s-r)). n = 0: 0 <= bound; n = 1: 1 <= bound (bound >= 320/pi).

## What would refute it; tests; where I expect weakness

Refutation: any admissible real tuple with the sum above the bound. Tests: both q, both signs of h, r = 0, s = b,
non-integer h, A, b, B; B/b various; ranges of A at both ends (x near 1/8 and near 1); sums at 60 digits.
Expected room: with the true curvature bounds the shortness constant could be about 34/9 (q = 2/3) and the bound
about 9/(pi z); so the mutants "16 for 32", "B/16 <= A", "s <= 2b", "5B/...", "q = 2" should NOT fail (room);
"q = 1" must fail (constant phase difference, sum = n). Weakest points I expect: (i) the statement is trivially
true unless n > 10B/(pi|h|(s-r)), i.e. |h|(s-r) > 80/(7 pi) and B > about 117: I expect it to say something at
sizes within reach (contrary to the coordinator's expectation); (ii) it covers only short separations, so the Gram
sum over all pairs (pull request 348) must handle the rest; (iii) real rpow and Lean conventions (the cast of j,
the let m); (iv) `reverse_mode`/`reflect` conjugation signs.
