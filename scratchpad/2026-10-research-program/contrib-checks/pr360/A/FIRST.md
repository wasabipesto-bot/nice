# FIRST.md, referee A of pull request 360 (written before reading the FC proofs)

Written from the statement in the notes (lines 10 to 42), the assignments paragraph, C4.38 §2.1 to §2.2 and the
imported definitions of 356 (`Long`, `graph`, `speed`, `depth`) and 358 (`successful`, `first`, `second`,
`start`, `units`), before reading the six FC modules.

## The statement in my own words

Pieces. Piece S (square fast): q = 3/2, fast coordinate w = b t^2 over the whole fast units
x = ceil(b/4) + i, 0 <= i < floor(4b/9) - ceil(b/4), slow coordinate G(w) = b (w/b)^(3/2) = b t^3.
Piece C (cube fast): q = 2/3, w = b t^3, x = ceil(8b/27) + i, i < floor(b (199/200)^3) - ceil(8b/27),
G(w) = b (w/b)^(2/3) = b t^2. An index i is successful when `Long (graph q b x) (speed q b x)`: there is
r in [0, 1] with r = 0 or G(x + r) an integer, r + d(G'(x + r)) <= 1, and floor G constant on
[x + r, x + r + d(G'(x + r))), where d(a) = 0.31 + 0.30/a.

Pool: the disjoint (tagged) union of the successful sets of S and C. For each pool element choose a witness r
and put D2 = floor of the square coordinate on the selected span, D3 = floor of the cube coordinate (on S: D2 = x
since the fast span lies in [x, x + 1) half-open from the left... D2 = x needs r < 1, which holds since
r + d <= 1 and d > 0; D3 = floor G(x + r); on C the roles swap).

Claims, for every real b with b at least the stated local threshold (notes: b >= 10000) and, for the count,
b >= (700 * 10000^8)^2:
1. (digits) 0 <= D3 < D2 < b for every pool element (D2, D3 natural numbers).
2. (unique_labels) for every two pool elements p != p' (same piece or not): D2(p) != D2(p') and D3(p) != D3(p').
3. (loss) for every finite set D of naturals: #pool - #clean(b, D) <= 2 #D, clean = both labels outside D.
4. (clean_count) #D <= 3b/10 implies #clean(b, D) >= 0.015 b.

## What would refute it

- Two successful units on one piece whose slow spans share a floor: possible exactly when a slow span has
  length <= 1/2 (two halves of one slow unit). The slow length is about a d(a) = 0.30 + 0.31 a >= 0.50667 at
  a = 2/3: slack only 0.00667, to be paid by the curvature/affine errors, O(1/b): refuted at small b, not at
  large b. The local threshold must make 0.00667 > (error).
- Across the split: a square label of S equal to one of C (both near 4b/9) or a cube label of S equal to one
  of C (both near 8b/27). S's fast units end at floor(4b/9), C's square coordinate starts at
  G(ceil(8b/27)) >= 4b/9; an equality is possible only through a rounding tie: test b with 9 | 4b, 27 | 8b.
- D3 = D2: impossible when b(t^2 - t^3) >= 1 with room; D2 < b needs the square span below b: on C the square
  coordinate is <= b (199/200)^2 < b.
- Loss above 2 #D: only if a label is not injective.
- The count: 0.615 b - 2(0.3 b) = 0.015 b exactly; any extra loss of order 1 would need b-room: 0.615 b is
  from 358 with room above b >= 4.9e69 (358 gives 0.6257 b - 0.01 b - 146).

## Small exact cases

- The slow-length bound at b = 10000 and near a = 2/3 (the worst a), exact rational bounds on the curvature.
- The tie cases at the split: b multiple of 27 (so 4b/9 and 8b/27 integers).
- Enumerate the successful units exactly for moderate b (say b up to a few thousand, on the M4), compute both
  labels from exact integer comparisons (G(w) >= k iff w^3 >= k^2 b on S, w^2 >= k^3 b on C), check
  injectivity per column on the pool, distinctness D3 < D2 < b, and record the smallest gap of slow spans.

## Where I expect a proof of this shape to be weakest

- The slow span lower bound: affine error 16/b counted at both ends plus the depth variation: whether the
  constant (the notes say 48/b) really covers the tangent error at the witness r (not at 0) and the change of d.
- The strictness: "length > 1/2" must be strict and the floor containment half-open on the right with closure
  end <= k + 1 (the `floors` lemma of 356 allows the end equal to the next integer).
- Whether the labels are defined from the witness actually chosen (Classical.choose) and whether D2 on the fast
  side is x itself or floor of x + r (same when r < 1).
- The statement being about the real parameter b while D is a set of naturals and the labels are nat floors:
  "D2 < b" for non-integral b, and natural subtraction in `units`.
