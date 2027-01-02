# FIRST.md, referee B of pull request 360 (written before reading the notes' proofs or the six modules)

Source: C4.38 §2.1 (uniqueness per power) and the last paragraph of §2.2 of
`contrib/lumen/full-heads/NOTES.md`; the statements of 358 as its Lean prints them (`first b`, `second b`,
`successful`, `before_exclusions`), read from `first-mass/FMRecord.lean`, and `Long`, `graph`, `speed`
(356, `CUModel`, `CUPowers`), `depth` (354, `MTTest`).

## The objects (from the Lean text of 358/356)

Piece 1 (q = 3/2): fast coordinate X = t^2 on [1/4, 4/9], slow Y = b (X/b)^(3/2) = b t^3 in fast units.
Piece 2 (q = 2/3): fast X = t^3 on [8/27, (199/200)^3], slow Y = b t^2.
Unit i of a piece: fast interval [s+i, s+i+1] with s = ceil(b u), 0 <= i < floor(b v) - s (full units inside
[b u, b v]). Successful: `Long`, i.e. some r in [0,1] with r = 0 or Y(r) an integer, r + d(a_r) <= 1
(a_r = the slope at r, d = `depth`), and floor Y constant on the half-open [r, r + d(a_r)).

## What the record's text asks for (my derivation)

Labels of a successful unit: the pair (floor b t^2, floor b t^3) at the points t of its long portion:
on piece 1 (s+i, floor Y(r)), on piece 2 (floor Y(r), s+i). Statements to be delivered:

1. (digits) Within a unit, D3 < D2 < b. D2 < b since t^2 < 1. D3 < D2 needs b(t^2 - t^3) >= 1 somewhere on
   the portion; min of t^2(1-t) on I is at the right end, (199/200)^2/200 = 0.00495..., so this holds from
   b >= 203 (my estimate: exact threshold to recompute). The record's "same-pair repeat impossible".
2. (unique labels) Each label injective on the pool first ∪ second (tagged), across the split too.
   Fast label: distinct units of one piece have distinct fast indices; trivial. Slow label: a long portion has
   slow extent ∫_r^{r+d} Y' > 1/2 strictly; two disjoint half-open portions of slow extent > 1/2 cannot sit in
   one slow unit. Needs a d(a) > 1/2 with slack: a d(a) = 3(1+a)/10 + a/100 >= 1/2 + 1/150 at a = 2/3, and the
   curvature drift of Y' over a unit, O(1/b), below that slack. Across the split: piece-1 t^2 indices are
   <= floor(4b/9) - 1 while piece-2 t^2 floors are >= floor(4b/9) (the long portion begins at t >= 2/3);
   piece-1 t^3 floors at points strictly below the unit's right end are <= ceil(8b/27) - 1 while piece-2 fast
   indices are >= ceil(8b/27). Both rest on half-open portions: the endpoint ties.
3. (loss) For any digit set D, #{units with D2 in D or D3 in D} <= 2 #D, by (2).
4. (clean count) #clean >= 0.615 b - 2 #D >= 0.015 b when #D <= 3b/10 and b >= threshold = (700*10^32)^2
   = 4.9*10^69 (from `before_exclusions`). No slack at #D = 3b/10: 0.615 - 0.6 = 0.015 exactly.

## What would refute it / small tests

- A pair of successful units sharing a slow floor (two long portions in one slow unit), especially at small b
  where curvature is large: test exactly at small b (the statements of 360 may carry weaker hypotheses than
  the threshold; the local lemmas should be tested where their hypotheses hold).
- A tie at the split: b with 4b/9 or 8b/27 an integer (b divisible by 9 or 27).
- D3 = D2 at some successful unit near t = 199/200 for small b.
- A Lean definition of the labels that is not the floor at a point of the portion (for instance the floor at
  the unit's left end, which differs when r > 0), or D not restricted to digits below b.

## Where I expect a proof of this shape to be weakest

(a) The strict half-unit slow span: whether it uses the slope at r (as `Long` does) with a proved drift bound,
and at which b it is claimed; (b) the split order with non-integral b u, b v (ceil/floor; b is real in 358);
(c) whether `loss` counts units by a union bound on two injective labels or silently assumes disjointness;
(d) whether b real (not natural) makes "digit < b" and the threshold meaningful; (e) the notes' 0.015 b vs
the record's 0.007 b (different first-level constant 0.615 vs 0.608: the Lean route is 358's, not §2.2's).
