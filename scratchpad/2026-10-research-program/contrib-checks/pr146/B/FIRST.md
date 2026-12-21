# PR 146 referee B: FIRST.md (written after reading NOTES.md §1 only, before the proof)

## Statement in my words

For every integer b >= 2, all integers p, q >= 0, a >= 0, s >= 0, H >= 1, an algorithm outputs exactly the
joint histogram h(u, v) = #{0 <= j < H : dig_b((a+sj)^2, p) = u, dig_b((a+sj)^3, q) = v} (in particular the
collision count sum_u h(u,u)), using at most C * b * H^(1-delta) * B^K operations, where C, K are absolute
constants (unstated; the model is presumably bit operations, or word operations on B-bit words), B bounds the
bit lengths of a, s, H, b, b^(p+1), b^(q+1), and delta = 1/176400 for arbitrary s, delta = 1/1008 when s = 1.
General form: for a fixed list of tests (e_i, p_i, w_i), e_i in {1,2,3}, block floor(n^e/b^p) mod b^w, the
sparse histogram in O(sum b^w * H^(1-delta) * poly(B)) with delta = product of per-test factors
1/2, 1/42, 1/4200.

Note: 1/42 * 1/4200 = 1/176400, so the joint exponent is the product of the square and cube factors.
1/1008 = 1/(42*24)? (to be seen).

## What would refute it

- Exactness: any (b,p,q,a,s,H) where the method (as described) gives a different histogram than brute force.
- Cost: a family (a,s,H) where the number of pieces (or work) of the method is >= c*H for large H, i.e. no
  saving; or a saving that needs H astronomically large relative to b^p (then the claim may be true but vacuous
  in the relevant range; not a refutation but a scope issue).
- The constant hidden in O(.) depending on b or p beyond poly(B) (e.g. through Diophantine constants).

## Small exact tests

- Brute force histograms for b in 2..16, p,q in 0..6, a,s random including s = 0, s a multiple of b^k,
  s near b^k, a = 0, H from 1 to 10^5.
- Count pieces against H for fixed (b,p,q,a,s), H = 10^2..10^6, and fit a log-log slope.
- Degenerate: s = 0 (constant), H = 1, p = 0 (last digit: periodic, trivial), positions beyond the length of the
  numbers (digit 0).

## Where I expect a proof of this shape to be weakest

1. Exact counting inside a piece: on a progression where the polynomial is "nearly affine mod 1", the digit is
   floor(f(j)) mod b with f quadratic/cubic; exactness needs handling of the floor crossings of the nonlinear
   residue, which are not automatically constant on a piece. The count of j with floor(alpha j + beta + eps(j))
   in a set needs either eps to never cross an integer boundary on the piece (must be checked exactly) or a
   fallback.
2. The short-step lemma (Heilbronn / simultaneous approximation for several quadratic coefficients at once):
   uniformity in the size of the coefficients (denominators b^(p+1) up to 2^B), and whether the exponent for
   several simultaneous tests really is the product of single-test exponents.
3. Recursion cost: nested progressions; the cost recurrence may lose a factor per level that is not bounded
   independently of H.
4. Cubes: Weyl differencing / van der Corput step for cubic coefficient; factor 1/100 suggests a non-optimal but
   possibly unproved simultaneous approximation for cubic terms.
5. "poly(B)" hiding a factor like 2^B or b^w per level.
