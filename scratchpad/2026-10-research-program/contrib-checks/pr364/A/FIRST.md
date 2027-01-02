# FIRST.md, referee A, pull request 364 (slow-children, claim 363)

Honesty note: written after reading the statement in NOTES.md and a first pass over the Lean text, before
working through any proof step and before any computation.

## The sentences offered for (C4.38 §2.1 second half, §2.3 in slow units, §2.4 "counting instead from the slow side")

§2.1: in a full slow unit, with slow slope a in fast units (fast range 1/a) and starting fast phase v, a portion
of fast length at least d = d(a) fits in one fast unit exactly when v ≤ 1 − d or v ≥ 1 + d − 1/a (total length
p_a/a); for the curved grids "up to a vanishing enlargement", with the slope taken anywhere in the parent at an
extra O(diam J) tolerance. §2.3: for all but o(b^j) parents, weighted counts in every circular interval equal
length × weight + o(b), uniformly in cuts, exceptional parents allowed to depend on the weights. §2.4: at most
(3b/10)p_a/a + o(b) long children have a forbidden slow digit.

## My own statement (what a finite statement must contain)

For q in {3/2, 2/3}, a parent P = A + j at scale B, slow units k = bP + r (0 ≤ r < b), the fast curve
Y_r(t) = m((k+t)/m)^q (m = bB) and its derivative H_r: for fixed weights 0 ≤ w ≤ 1, one exceptional set E of
parents with #E ≤ B/(4T²) (from C4.109) such that for j ∉ E, every cut u ≤ v ≤ b and every reference point z of
the parent with h = q z^(q−1) = 1/a in [1, 3/2]:
  Σ_{u≤r<v} w_r·[unit r contains a long child] ≤ (p_a/a + c·ε)Σ w_r + 12b/T, ε the slope drift over the parent.

Derivation (mine): if H ≥ h − ε on the unit and Y(1) − Y(0) ≤ h + ε, a witness in the first fast cell forces
{Y(0)} ≤ 1 − d(1/h) + 0.3ε; a witness in a later cell forces Y(1) ≥ ⌊Y(0)⌋ + 1 + d − 0.3ε, hence
{Y(0)} ≥ 1 + d(1/h) − h − 1.3ε. Excluded open arc length 0.62 − 0.4h − 1.6ε; complement p_a/a + 1.6ε, since
p_a/a = 0.4h + 0.38. With ε = c₀/B and Σw ≤ b ≤ B the extra term is at most 1.6c₀·(b/B) ≤ 1.6c₀.
True drift: max |d slope/dx| on [1/8,1] is 32/9 (q = 2/3 at x = 1/8); 3/4·√8 < 2.2 for q = 3/2. So c₀ = 32/9
would do; any c₀ ≥ 32/9 is valid.

## What would refute it

A unit containing an actual long child (cutoff at the cell's left end, either a unit start or a fast crossing)
whose phase {Y(0)} lies strictly inside (L, R); E depending on u, v, z or a; a tie at L or R excluded; the arc
longer than p_a/a + 1.6ε.

## Small exact tests

Linear model (exact rationals): all h = 1 + i/100, phases k/200 and the ties L, R; witnesses in the first, second
and third fast cell. Curved: real parents at b = B ≥ 1600 (16/B ≤ 1/100), every unit of a parent, reference
z at both ends of the parent, floors by exact integer roots.

## Where I expect weakness

(1) Whether `Supports` is implied by an actual long child (left end at a fast crossing inside the unit; cutoff
at the left end, not at the reference). (2) The quantifier order of E. (3) Whether 12b/T comes with the exact
hypotheses of C4.109's `all_arcs`. (4) No content at reachable b (inherited (32T⁴)⁵).
