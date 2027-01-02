# FIRST.md (referee B, pull request 372), written before reading the contribution's proofs

Written from C4.38 §2 (full-heads NOTES lines 79 to 278) and the assignments paragraph of 372 only.

## What the record's sentences say (the step 372 is offered for)

C4.38 §2.4, first two sentences: "In a long parent take a at its left endpoint. There are bℓ + O(1) complete
fast units at depth j+1." and "In both counts the at most two partial units at the parent ends cost only O(1)."
With the end of §2.4: the clean long children of a non-exceptional clean long parent are again long cells of
the next level, so the induction can be repeated ("Starting from §2.2 we obtain ≫_T b^T clean long cells").

With quantifiers. Fix a piece (q = 3/2 or 2/3 in the fast coordinate), a level j ≥ 1, scale B = b^j. A long
parent is an interval J = [x, y) of fast coordinate (at scale B, fast span ℓ = B|F(J)| ≥ d(a(t_J)), a at the
LEFT endpoint) on which both ⌊B F⌋ = P and ⌊B S⌋ = Q are constant. Then for every such J:

(i) the complete level-(j+1) fast units inside J are the indices r with bP + r in [b·(BF(x)), b·(BF(y)));
  i.e. r from u = ⌈b(X − P)⌉ to v = ⌊b(Y − P)⌋ (X = BF(x), Y = BF(y) in fast grid units), half open [u, v);
  v − u ≥ b(Y − X) − 2 ≥ b·d(a) − 2 (at most two partial units lost; if b(X − P) is an integer only the right
  end loses, at most one each side in all cases: loss < 2 strictly unless both ends fractional);
(ii) all those units lie inside the parent's slow cell: the slow coordinate over each unit stays in
  [bQ, bQ + b) at scale bB (because the slow coordinate over J stays in [Q, Q+1) at scale B);
(iii) the slope used downstream (a) is the one at a common reference point of the parent, with the
  O(diam J) tolerance of §2.1's last sentence;
(iv) a selected child (a long, clean, fresh fast unit r of the next level) is again a long cell at scale bB,
  with labels P' = bP + r (fast) and Q' = ⌊bB·S⌋ = bQ + (slow digit); these labels are the actual floors, and
  the child's interval is contained in the parent's.
(v) The count: outside exceptional parents, at least 0.005b such children (§2.4 end).

Constants the record leaves as o(b), O(1): the two partial units (O(1)), exceptional parents o(b^j).

## What would refute a formal version

- rounding outward (floor at left, ceil at right) would include a partial unit outside J;
- at an integral endpoint tie (b(X − P) integer) the left unit must be kept, at the right end (b(Y − P) integer)
  the unit starting at v is outside: half-open [u, v) must be used; a closed range loses containment;
- a claimed v − u ≥ b·d − 2 when ℓ is only ≥ d − (something) is false; with ℓ ≥ d exactly, v − u ≥ bd − 2 holds
  since ⌊z⌋ − ⌈w⌉ > z − w − 2; is it ≥ or >? (strict > z − w − 2 in the reals; ≥ in integers when v − u, b·d
  are integers: tie case v − u = bd − 2 cannot happen unless both fractional parts are zero... check);
- the child's slow label not bQ + digit (a slow unit crossing inside the fast unit) ⇒ child not a cell;
- a slope taken at the child's left endpoint versus the parent's reference point: a different a changes d(a).

## Small exact cases

b from 2 to 60, B = 1 (level one) and B = b, rational x, y; q = 3/2 and 2/3; integral endpoint ties
b(X − P) ∈ ℤ and b(Y − P) ∈ ℤ; ℓ = d(a) exactly; the count v − u and the containment of [bP+r, bP+r+1) in
[bX, bY); the slow containment for the units (exact with rational powers: compare cubes/squares of integers).

## Where a proof of this shape is weakest

- "common reference": whether the reference point lies in each unit's parent and whether Away / Block of 368
  and 370 hold over the whole rounded cut, not only at one point;
- the slow-cell containment at the right end of the last unit (the unit [v−1, v) ends at ≤ bY, and S there may
  touch bQ + b exactly: half-open at the top);
- branching's count: how many children and how the exceptional sets E, F enter (per slope? per cut?); the
  hypotheses of 366 / 370 discharged or carried;
- the inherited length of a child: is the child long by the SAME rule (cutoff at its own left endpoint)?
