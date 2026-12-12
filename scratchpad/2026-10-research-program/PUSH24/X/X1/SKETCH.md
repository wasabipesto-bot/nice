# X1 (lattices): sketch (2026-12-12 02:40 UTC)

**What is already closed (A1, `BX/a1-progressions/NOTES.md` D1/E5).** Any method that *prescribes* the w digits of
an interior window and asks a solver (lattice, Coppersmith, exact index) for the n that match pays at least one call
per allowed prescription plus one per returned n; with equidistributed middle digits that is one digit of cut per
prescribed digit, never two, so it loses to the digit tree whatever the solver costs.

**What X1 adds (the only lattice-specific escape I can see).** A lattice call is not limited to one prescription: it
solves "x in a box, a polynomial of x in a *convex* set mod M". So one call can cover many prescriptions at once (an
interval of window values V, or a box in the window's digit coordinates). The counting identity then reads
cost ≥ #calls + #{x whose window lands in the union of the call sets}. The question is whether the allowed set
(window digits pairwise distinct and avoiding the digits the ends already certified) can be covered by few convex
pieces that are nearly tight. Second, independent of covers: the Coppersmith-type condition for one call to be
solvable output-sensitively (how long must the prescribed block be relative to the unknown part x, for a quadratic
and a cubic) and what that does to the call count.

**Plan.**
1. Single call: implement exact LLL (fractions, std lib) on the linearised lattice for
   f(x) mod M ∈ [A, A + W), f quadratic/cubic, |x| < X; measure the success rate against w/u (block length over
   unknown length) and state the bound; then insert it into the call count.
2. Covers: in the join setting at bases 14–24 (fixed top and bottom, gap x of g digits, used set U from the ends),
   for every interior window of n², n³: exact costs of (i) the digit tree on x (baseline), (ii) the best interval
   cover of the allowed window values chosen from U alone (expected-cost optimal merge of runs), (iii) digit-box
   covers; all with unit cost per call (generous to the lattice).

**Success** would be: a cover family whose exact cost (calls + outputs) is below the tree's by ≥ ×1.3 at some base,
with a trend that does not fall with b; or a single-call bound with block length < unknown length (which would break
the counting identity's premise).

**Kill criterion.** If at every base and window the best cover costs more than the tree (calls + outputs, unit
solver cost), and the single-call bound needs block length ≥ unknown length (so calls ≥ b^u·P_u), X1 is dead.
