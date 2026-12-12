# X6 (own idea): top certificates on output-cell intervals, not on digit prefixes of n

Started 2026-12-12 02:56 UTC.

## The idea

Every method so far, and the view model of ROUND3 that bounds them, holds top-side certificates on **digit
prefixes of n**: a top entry is the interval I_P = [P·b^f0, (P+1)·b^f0), and it certifies the output digits that
are constant on all of I_P. But a leading digit of n² at position j is constant on intervals whose endpoints are
√(c·b^j), not multiples of b^f0. When I_P's image straddles a cell boundary at the first uncertified position,
I_P loses that digit for *all* its n, although I_P splits into 2–3 pieces on each of which it is certified.
ROUND3 §2 step 1 says "every certificate is a tree node (residue classes or intervals)"; the view-model optimum
was computed over digit-aligned nodes only, so **cell-aligned pieces are outside the model that the flat join
was shown to be near-optimal in**.

Scheme ("refinement level r"): split each live top prefix at the cell boundaries of the next r uncertified
positions of n² and of n³ (above the bottom's depth k), drop pieces whose certified digits repeat, and pair each
live piece only with the bottom residues whose n falls inside it (a contiguous range of n mod b^f0 within the
key bucket, so the join keeps its form: bucket sorted by the low part, one range per piece). The cost of a piece
is one extra endpoint evaluation; level 1 gives at most ~3 pieces per prefix, far cheaper than deepening the top
by a full digit (b children).

## Success

A reduction of the **pair term** (pairs touched, at the same shape) by **≥ ×1.3** at level 1 or 2, with the piece
count below 2× the prefix count, and the gain holding (not shrinking) as b grows over 14–30; or equivalently a
≥ ×1.3 reduction in total modelled cost (top entries + bottom entries + w·pairs, w = 1 and 1/64) against the
best plain shape at each base.

## Kill criterion

Gain on the pair term below ×1.15 at level 1 and level 2 at every base ≥ 18 measured, or a gain that is only
reproduced by an equally cheap plain shape (i.e. total-cost ratio against the best plain shape < ×1.1), or the
gain falls with b. Also killed if the production top list already splits at output-cell boundaries.

## Experiment

Exact, every n of the nice range at bases 14–30 (where enumerable): for each shape (t, k) and refinement level
r ∈ {0, 1, 2, ∞-capped}, count top entries/pieces, bottom entries, pairs touched (n in a live piece with live
bottom residue and root class), survivors of the mask AND. Script `cells.py`.
