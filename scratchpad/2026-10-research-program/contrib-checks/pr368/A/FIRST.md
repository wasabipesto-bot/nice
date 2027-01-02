# Pull request 368 (child-match), referee A: first reading

Written after a first pass over NOTES.md and the five Lean statements (not before, as the method asks: see
the report, "Rule breaches"); the derivation below is my own, from C4.38 §2.1 and §2.4 and the imported
definitions, and was written before any of the checks in this folder.

## What the record needs (C4.38 §2.4, "Counting instead from the slow side")

Parent cell J = (fast parent P) x (slow parent Q) at scale B, children at scale m = bB, G(x) = m (x/m)^q the
slow coordinate as a function of the fast one, q = 3/2 (left piece) or 2/3 (right piece), p = 1/q.
For a fast cut [u, v) of complete fast units k = bP + i whose slow image lies in [bQ, bQ + b]:

(a) each long child (selected portion [x_i, y_i) of length d(G'(x_i)) in one fast unit and one slow unit)
    has fast label i and slow label s_i = floor(G(x_i)) - bQ, with 0 <= s_i < b;
(b) i -> s_i is injective (strictly increasing): slow spans have length > 1/2 (strict) and are disjoint;
(c) if s_i is in D the slow unit bQ + s_i "supports" a long fast portion, i.e. is counted by the slow-side
    forbidden count over the slow row; so #{i kept : s_i in D} <= #bad(full slow row), by (b), and
    #both >= #kept - #bad;
(d) with the two marginal bounds (366's `joint`): #kept - #bad >= c*b outside exceptional parents, for one
    exceptional set per row, chosen before the cut and the slope.

Own constants: nothing new enters in (a) to (c) except m >= 10000 (used by 360 for slow width > 1/2:
a d(a) = 0.31a + 0.3 >= 0.50666..., slack 1/150 against the O(16/m) drift); the 0.006 of (d) is 366's.

## What would refute it

Two kept indices with the same slow label (e.g. natural subtraction truncating a label to 0 when the image
leaves the slow parent below, or a weak half width); a rejected index whose slow unit fails the support test
(e.g. if the test were restricted to the image of the cut: clipped units); a hypothesis of `joint` that the
covered cut cannot supply (slow cut, slope, reference point, v <= b).

## Small exact cases

b = B = 216 (m = 46656) and other small (b, B) with bB >= 10000, both pieces, every fast unit of a covered
cut, every admissible choice of the portion offset (the Lean `offset` is a `Classical.choose`: every choice
must work), masks D of several shapes; ties G(k) integral decided with integers.

## Where I expect weakness

The inverse-function step (height p (height q x) = x needs x >= 0; slope reciprocity at positive points);
whether `Supports` of 364 is the full-unit test (clipped units); natural subtraction in the label; whether
`matched` passes l = 0, r = b and y = z^q correctly to `joint`; that `matched` is empty below b about 1e102.
