# Assignments, 2027-01-01, fourth batch (pull requests 344, 346, 348, 350 and 352; merged 23:43 UTC on 2027-01-01, public repository at `1d8e5e4e`; written 23:53 UTC on 2027-01-01)

Brief: `contrib-checks/BRIEF-CHECK.md`. **The opening paragraph of `contrib-checks/ASSIGNMENTS-2027-01-01c.md`
(its lines 3 to 12, with the parts of the earlier files it names: machines and rules, formalisations, the two
referees' methods, `FIRST.md`, the compile report, "What is recorded", "Verdicts", and the rule to read the load
in a call of its own before any Python on ivory) is in force word for word**, with three changes: the compile
report of this batch is `contrib-checks/compile-2027-01-01d/REPORT.md` (the statements as Lean prints them are in its
`logs/Check344.log`, `Check346.log`, `Check348.log`, `Check350.log`, `Check352.log`); if it exists when your
verdicts are written, compare it with your reading and say so; do not wait for it; and, new: **a run on the M4
that would take more than ten minutes is not started, or is cut to a size that fits, and the report says so; no
referee pauses to wait for a run** (in the last batch one referee paused for a run that had already ended).

| Pull request | Claim | Topic folder | Files (lines) | Reports | M4 folders |
|---|---|---|---|---|---|
| 344 | 343 | `grid-start` | `NOTES.md` (111), seven Lean modules (350: `GDPoints` 47, `GDInterval` 44, `GDRank` 58, `GDPartition` 50, `GDCount` 42, `GDStart` 51, `GDRecord` 58), `check.py` (86), `reproduce.sh` (108) | `contrib-checks/pr344/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr344-a/`, `-b/` |
| 346 | 345 | `parent-phases` | `NOTES.md` (82), five Lean modules (308: `PPCurve` 58, `PPMotion` 62, `PPStrip` 77, `PPTest` 65, `PPRecord` 46), `check.py` (53), `reproduce.sh` (50) | `contrib-checks/pr346/…` | `~/claude/contrib-check-pr346-a/`, `-b/` |
| 348 | 347 | `weighted-parents` | `NOTES.md` (112), eight Lean modules (394: `WPGram` 43, `WPFar` 68, `WPRow` 56, `WPPrefix` 49, `WPIntervals` 37, `WPBound` 42, `WPPeak` 59, `WPScale` 40), `check.py` (63), `reproduce.sh` (51) | `contrib-checks/pr348/…` | `~/claude/contrib-check-pr348-a/`, `-b/` |
| 350 | 349 | `phase-intervals` | `NOTES.md` (149), nine Lean modules (479: `PIKernel` 54, `PIArc` 51, `PIUpper` 58, `PIDiscrepancy` 48, `PIParents` 67, `PIException` 48, `PIRecord` 55, `PIEndpoints` 64, `PIAll` 34), `check.py` (109), `reproduce.sh` (87) | `contrib-checks/pr350/…` | `~/claude/contrib-check-pr350-a/`, `-b/` |
| 352 | 351 | `first-level` | `NOTES.md` (97), four Lean modules (185: `FLBend` 57, `FLScale` 51, `FLMode` 39, `FLCount` 38), `check.py` (44), `reproduce.sh` (84) | `contrib-checks/pr352/…` | `~/claude/contrib-check-pr352-a/`, `-b/` |

At most 250 lines a report. Do not read the other referee's files before your own verdicts are written. **Treat
every claim as wrong until you have checked it.** Where this file names a case as "failing" or "holding", or gives
a number, a constant, a substitution or a namespace, that is the coordinator's expectation and may be wrong: find
out and say which it is.

## What is recorded, in addition

The nine questions (`contrib-checks/ASSIGNMENTS-2026-12-31c.md`, lines 19 to 47, and the section "What is
recorded, in addition" of `contrib-checks/ASSIGNMENTS-2027-01-01.md`, lines 24 to 72, as the third batch of
2027-01-01 put them in force) are answered by both referees for each pull request, each in a section of its own.
Recorded since (read the entries C4.102 to C4.105 of `EXPERIMENTS.md`, each with its limits, and the statements
printed in `contrib-checks/compile-2027-01-01c/REPORT.md`): C4.102 (336, `parent-integral`), **C4.103** (338,
`grid-rows`, `Lumen.GridRows`: from a lower count of good points of the shifted grid on the wide window to
C4.41's `prefixCount`; the lower count a hypothesis, false at every small size decided), **C4.104** (340,
`wide-count`: from a start at depth T and one-step increments on the wide window, both hypotheses, to that lower
count), **C4.105** (342, `grid-size`, `Lumen.GridSize`: the choice of sizes and the link `prefix_rows`;
conditional; nothing below b > 2^12800). Earlier entries this batch stands on:

- **C4.38** (`contrib/lumen/full-heads/NOTES.md`, pull request 208; WRITTEN ONLY): §2, lines 79 to 278, the
  uniform positive start in continuous measure: for every fixed T and t uniform on I = [1/2, 199/200), for b
  large and any alphabet that omits at most 3b/10 letters, the probability that the first T digits of t² and of
  t³ are jointly distinct and in the alphabet is bounded below by a positive constant that depends only on T.
  §2.1 the intersections of the two grids and the long cells, with a cutoff that depends on the slope; **§2.2 the
  first level** (the phases {b·g(k/b)} at the fast left endpoints are asymptotically uniform, also on each fixed
  subinterval, g(u) = u^(3/2) or u^(2/3), by a second-derivative estimate); **§2.3 the average over parents,
  including the forbidden mask** (for all but o(b^j) long parents the weighted count of the phases
  m·g((bA+r)/m), m = b^(j+1), in ANY interval of the circle is its length times the weight sum plus o(b), for
  weights in [0, 1] that are the same for all parents, the exceptional parents allowed to depend on the weights,
  and the same in slow units); §2.4 the induction through a fixed depth. Its §3, lines 280 to 339, names the
  discretisation in one sentence: "replacing continuous measure in §2 by that grid costs O(b^T/N) uniformly, by
  counting on the O(b^T) intervals cut by the powers".
- **C4.41** §5 (1) (`contrib/lumen/cube-lifts/NOTES.md`, lines 265 to 326; written only): the same start and its
  discretisation, on the shifted grid.
- **C4.72** (`first-derivative`: `Lumen.KL.first_derivative` in `KLMean.lean`, the Kuzmin-Landau bound, in Lean),
  **C4.73** (`second-derivative`: `Lumen.Second.second_derivative`, in Lean), **C4.84** (`finite-smoothing`) and
  **C4.86** (`smoother-spectrum`, `SSBounds.lean`): the finite Fejér smoother and its bounds, in Lean; **C4.83**
  (`stable-endpoint`: `normalizer` and its lower bound); **C4.97** (`uniform-transfer`: `event`, `sample`).

**State of the record before this batch.** Open and unclaimed in the assembly of C4.41 §5: the one-step estimate
on the wide window [1/2, 199/200) for alphabets with 7s of 10s digits, and the positive uniform start in
continuous measure (C4.38 §2, written only). Claimed and now offered: the discretisation of the start (claim
343). **Conjecture 4 is OPEN and nothing here decides it. No referee writes that conjecture 4 is proved,
disproved, refuted or false, or that anything here bears on whether it is true.** Of a hypothesis at small sizes
write "fails" or "is false at", not the two words above.

**What this batch offers.** 344: the discretisation, in Lean: the count of good grid points against N times the
volume of the clean event, to within 2b^T − 1; the proportions; and a link `continuous_input` in which the
shifted start assumed by C4.105 is replaced by a lower bound in continuous measure, which REMAINS A HYPOTHESIS,
as do the increments. 346, 348, 350, 352: four finite and explicit statements, in Lean, by the contributor's
account towards §2.3 and §2.2 of C4.38: a bound for the correlation of two digit columns along the parents
(346); from it, a mean-square bound over the parents for the largest weighted sum over digit subintervals, one
fixed mask (348); from that and the finite smoother, weighted counts in every circular interval for all parents
but an explicit exceptional number (350); and the first level with no exception (352). **None of them proves the
positive start**: §2.1 (the long cells and their thresholds), the count of long clean children and §2.4 are not
in this batch (claim 353, open, is about the varying thresholds of §2.1 and §2.2). **The chain:** 346 imports
`KLMean` (C4.72) and one Mathlib module; 348 imports `PPRecord` (346); 350 imports `SSBounds` (C4.86) and
`WPScale` (348); 352 imports `PIAll` (350) and cites C4.73; 344 imports `GRRecord` (C4.103) with two Mathlib
modules, and its last module `GSLink` (C4.105). **All five are merged and NOT refereed and NOT recorded.** Each
referee has ONE pull request and takes the end statements of the earlier links AS GIVEN, exactly as their Lean
sources state them (read those statements, not their proofs; do not referee them; a doubt about an earlier link
is one line of your hand-back): the referees of 348 take `pair` of 346; those of 350 take `power_scale` of 348;
those of 352 take `discrepancy`, `Arc` and what else of 350 the sources use; those of 344 take the recorded
statements of C4.103 to C4.105. Every referee says exactly which recorded statements and which statements of
earlier links their pull request uses, with which hypotheses, and which of its statements would stand if each
were withdrawn.

**For every pull request, besides its own points:** (i) say in one paragraph exactly which sentence or display
of C4.38 §2 (or §3, for 344) each end statement formalises, and what of that sentence it does NOT give: the
ranges (which b, B, which parents, which digits, real or integer), the order of the quantifiers (the mask fixed
before the exceptional set; the interval chosen after it), the place of the error (relative to b, to the mass,
to the number of parents). The record's route in §2.3 (a mean square over the slope α, then summation by parts)
is not the contributed route (pair correlations, a Gram sum): say whether the contributed statements deliver
what §2.3 asserts, more, or less. (ii) Say from which size on each end statement says more than the trivial
bound, in exact numbers (the coordinator expects: nowhere within reach of a computation). (iii) Where the
hypotheses hold at sizes within reach, test the statement itself with your own code in exact or certified
arithmetic; where they do not, test the inner statements that do apply at small sizes, and say which is which.
(iv) Can the hypotheses hold together, and is any one vacuous?

## Pull request 344, `grid-start` (claim 343: the discretisation of the start on the shifted grid)

Public declarations (namespace `Lumen.GridStart`; 20 theorems and 6 definitions by a count): `upper`, `lower`
(`GDPoints`); `band`, `finite_volume`, `interval_error` (`GDInterval`); `index`, `clean`, `piece`, `in_band`,
`index_lt`, `ordered`, `connected` (`GDRank`); `pieces`, `measurable`, `total_volume`, `points`, `mem_points`,
`total_count` (`GDPartition`); `discrepancy`, `fraction`, `fraction_bounds`, `band_error` (`GDCount`);
`proportions`, `start` (`GDStart`); `ample`, `continuous_input` (`GDRecord`). **As the notes read:** for b ≥ 1,
T ≥ 0, a finite alphabet Z, a real shift ξ, real N > 0, I = [1/2, 199/200) and E the clean joint digit event at
depth T (C4.97's `event`): `discrepancy`: |H − N·vol(E)| ≤ 2b^T − 1, H the number of good grid points
t = (j+ξ)/N; `proportions` (N ≥ 5): |H/W − vol(E)/(99/200)| ≤ 8b^T/N, W the number of grid points in I;
`start`: from 2α ≤ vol(E)/(99/200) and 8b^T ≤ αN to α ≤ (H/W)/`normalizer`; `ample`: under C4.105's sizes and
2·depth δ ≤ s, 8·b^(depth δ) ≤ α·grid b p s; `continuous_input`: C4.105's link with its start replaced by the
continuous bound.

Points beyond the nine:
- (a) **`discrepancy`, as printed.** Derive it on paper before reading the Lean: on I the event is a union of
  pieces cut by the jumps of ⌊b^T t²⌋ and ⌊b^T t³⌋; how many pieces at most (the notes: the sum of the two
  prefix addresses takes at most 2b^T − 1 values on I: recompute the count from the ranges of t² and t³ on I);
  each piece an interval, half-open on which side; the count of grid points in an interval against N times its
  length. Is 2b^T − 1 what the argument gives, and is there room? N real and not an integer, ξ any real (not
  only [0, 1)), Z any finite set (not only digits below b), T = 0, b = 1: what does the statement say at each?
  Which volume (`volume.real`?), and is measurability proved or assumed? Simultaneous jumps of the two powers
  (t = 2/3 at b = 27): how are they handled?
- (b) **`proportions`, `band_error`, `fraction`, `fraction_bounds`**: |W − 99N/200| ≤ 1, W > 0 from N ≥ 5;
  recompute the constant 8; what the statement says at N < 5 and where W = 0 (division by zero in Lean is 0).
  Is `fraction b T Z` the probability of the record's §2 (continuous uniform measure on I, the first T digits of
  both powers, floors at the boundaries)?
- (c) **`start`**: is `normalizer b #Z T` the record's p_T = (z)_{2T}/b^{2T}; which of its properties is used
  (only that it is at most 1?); so the conclusion is a LOWER bound for the normalised proportion: is that the
  start hypothesis of C4.104 and C4.105 word for word (read `wide_lower` and `prefix_rows` as printed in
  `contrib-checks/compile-2027-01-01c/REPORT.md`: the same normalisation, the same quantifiers over Z and ξ, the
  same depth)? The record also uses an upper bound at depth T ("bounded above and away from zero"): is one
  needed by the recorded links, and is one given?
- (d) **`ample`**: recompute 8·b^T ≤ α·N from s ≥ `minimum δ α`, b = 10s, 2·depth δ ≤ s and C4.105's
  `density_bound`; the hypothesis 2·depth δ ≤ s is new: is it needed, and what does it cost at the record's
  sizes?
- (e) **`continuous_input`, as printed**: its hypotheses are those of `prefix_rows` less the start, plus the
  continuous bound `∀ Z ⊆ range b, 7s ≤ #Z → 2α ≤ fraction b (depth δ) Z` and 2·depth δ ≤ s, and no more? Its
  conclusions: 0 < L, α·grid/(16·4^s) ≤ L and `prefixCount p Q b s L S`: which L (free, or the floor of C4.105)?
  Is the composition with `rectangle` of C4.103 made anywhere? Is the continuous bound what C4.38 §2 would
  deliver (an absolute lower bound for every alphabet with at least 7s of the 10s digits, at the fixed depth
  T = depth δ, for large b), or more, or less?
- (f) **What the continuous bound asks at small sizes**, with your own code: the least value of `fraction b T Z`
  over alphabets with 7s of 10s digits at b = 10 and 20, T = 1 and 2 (exactly, or by a certified search; say
  which), and the proportion H/W beside it for a few N and shifts. This is information about the hypothesis,
  not a test of the theorem: at the depth the record needs nothing is within reach; say so.
- (g) The notes' controls with your own code, in exact arithmetic (b = 1, 2, 3, 4, 6, 8, 10, 27 and T = 0, 1, 2:
  1,634 cells, six simultaneous internal cuts, 3,000 count comparisons, 2,400 fraction comparisons; the two
  endpoint changes at N = 200; the left-limit control at t = 2/3, b = 27, T = 1, Z = {8, 12}).
- (h) The rules of claim 343 (read the issue), one by one.
Mutants (B all, A at least two): 2b^T − 2 and b^T in `discrepancy` (find an instance that exceeds each, or say
there is room); N ≥ 4 in `proportions`; the constant 4 in place of 8; the band closed on the right; α in place
of 2α in the continuous bound; `ample` without 2·depth δ ≤ s.

## Pull request 346, `parent-phases` (claim 345: the correlation of two digit columns along the parents)

Public declarations (namespace `Lumen.ParentPhases`; 19 theorems, 10 definitions and 2 structures by a count):
`domain`, `Curved`, `ord1`, `ord2`, `pos`, `powers` (`PPCurve`); `coord`, `phase`, `speed`, `bend`, `location`,
`width`, `moves`, `along`, `slope_ratio` (`PPMotion`); `Span`, `sep`, `sep_bounds`, `inside`, `strip`, `falls`
(`PPStrip`); `cost`, `corr`, `estimate`, `reflect`, `corr_product`, `reverse_mode` (`PPTest`); `graph`,
`correlation`, `exact_phase`, `pair` (`PPRecord`). **As the notes read:** `pair`: for reals b, B > 0, m = bB,
h ≠ 0, q = 3/2 or 2/3, 0 ≤ r < s ≤ b, 32|h|(s − r) ≤ B, B/8 ≤ A, A + n ≤ B:
|Σ_{j<n} e(hm((b(A+j)+s)/m)^q)·conj(e(hm((b(A+j)+r)/m)^q))| ≤ 10B/(π|h|(s − r)).

Points beyond the nine:
- (a) **`pair`, as printed** (`Span b B |h| r s A n`: read the structure field by field): derive it on paper from
  the Kuzmin-Landau bound: the difference of the two phases as a function of the parent index, its derivative
  |h|·b·(g′(y) − g′(x)) with y − x = (s − r)/(bB), by the mean value theorem in [z/5, 16z] for
  z = |h|(s − r)/B; 16z ≤ 1 − z/5 from the shortness; monotone from the antitone second derivative. Recompute
  the bounds 1/5 ≤ g″ ≤ 16 on [1/8, 1] for g = x^(3/2) and for g = −x^(2/3) exactly, and that every argument
  (b(A+j)+r)/m with j < n lies in [1/8, 1] (the upper end with s = b). Which form of C4.72 is used (its
  hypotheses, its constant: 2/(πδ)?), and is it applied with the step and the strip the notes name?
- (b) **The ranges**: A, r, s, h, b, B are REALS: say what the statement covers beyond the record's integers
  and whether anything the record needs is lost (integer parents A + j with A = ⌊b^j F⌋ − … , digits r, s,
  integer modes h, B = b^j with j ≥ 1 INCLUDING j = 1, where the record says the curvature error has order
  one). The sign of h, the two orientations (`graph`, `correlation`, `reverse_mode`, `reflect`): check the
  conjugations. n = 0 and n = 1.
- (c) **The shortness 32|h|(s − r) ≤ B**: the control without it (b = B = h = 100, A = 16, r = 0, s = 81,
  q = 3/2, n = 1) recomputed exactly; is 32 needed or is there room (the argument needs 16z ≤ 1 − z/5 only)?
- (d) With your own code: the sum against the bound at sizes of your choice (both q, both signs, several B/b,
  r, s at the edges 0 and b, non-integer h and A), to certified precision; the largest ratio you see (the
  notes: about 0.233).
- (e) The notes' `check.py` counts (416 sums, 869,912 slope samples) with your own code as far as ten minutes
  allow.
- (f) The rules of claim 345, one by one.
Mutants (B all, A at least two): 16 in place of 32; B/16 ≤ A; q = 1; q = 2; the bound 5B/(π|h|(s − r));
s ≤ 2b.

## Pull request 348, `weighted-parents` (claim 347: the largest weighted sum over digit subintervals, in mean square over the parents)

Public declarations (namespace `Lumen.WeightedParents`; 25 theorems, 6 definitions and 1 structure by a count):
`dot`, `swap`, `energy`, `trivial_dot` (`WPGram`); `Data`, `entry`, `entry_le`, `far` (`WPFar`); `span_length`,
`band`, `row`, `segment` (`WPRow`); `block`, `budget`, `tail_le`, `full_le`, `prefix_le`, `interval_le`
(`WPPrefix`); `interval_sq`, `all_intervals` (`WPIntervals`); `whole`, `weighted`, `saving` (`WPBound`); `cuts`,
`allowed`, `has_cuts`, `peak`, `below`, `achieved`, `maximal`, `exceptional` (`WPPeak`); `power_scale`
(`WPScale`). **As the notes read:** `power_scale`: for positive integers D and b, real h with |h| ≥ 1 and
32|h| ≤ D, D⁵ ≤ b ≤ B, B/8 ≤ A, A + n ≤ B, q = 3/2 or 2/3 and ONE sequence of complex weights with |w_r| ≤ 1,
with P_j the largest of |Σ_{r=a}^{c−1} w_r·e(hm((b(A+j)+r)/m)^q)| over the cuts 0 ≤ a ≤ c ≤ b:
D²·Σ_{j<n} P_j² ≤ 64·B·b², and D²·ε²·#{j : P_j ≥ εb} ≤ 64·B for every ε > 0. Under `Data` with any L ≥ 1,
32|h|L² ≤ B: `weighted`: Σ_j |Σ_{r ∈ [a_j, c_j)} …|² ≤ 8nL⁴ + 56·(b/L²)²·B·L³.

Points beyond the nine:
- (a) **`whole`, `segment`, `row`, `far`**: derive on paper the bound for one block of L² consecutive digits:
  the square opened into a Gram sum over pairs of digits, the diagonal, the pairs bounded by `pair` of 346
  (every pair inside a block is short: check that 32|h|L² ≤ B is what `Span` needs), the sum of 1/(s − r):
  recompute the constant 7 and the power L³, and say what was given away.
- (b) **`all_intervals`, `weighted`**: from whole blocks to EVERY subinterval with cuts that depend on the
  parent: how (all K = b/L² blocks by Cauchy-Schwarz and the two partial blocks trivially?); recompute
  8nL⁴ + 56K²BL³; natural division in b/L².
- (c) **`power_scale`, as printed**: the substitution L = D²; recompute 8nD⁸ + 56·B·b²/D² ≤ 64·B·b²/D² from
  D¹⁰ ≤ b² and n ≤ B; the second clause by Chebyshev. **The order of quantifiers, read from the printed
  statement: the weights are fixed before the parents; the cut is chosen inside the sum, parent by parent
  (`peak`); say so or say what is printed instead.** Is the saving a factor D² against the trivial B·b², with
  D at most b^(1/5), and the frequencies limited to |h| ≤ D/32?
- (d) **The negative controls** (a mask chosen parent by parent: complex at D = 32, binary by quadrants at
  D = 64; b = B = D⁵, A = B/8, n = 7B/8, h = 1): recompute the two inequalities exactly, and from which D each
  construction first exceeds the bound (the coordinator's arithmetic: 9 and 49; check it).
- (e) With your own code, exact cuts by exhaustion: `weighted`, `whole` and `saving` at small sizes where `Data`
  holds (L = 1 and 2, both q, both signs, masks: zero, full, binary, complex, one adversarial for a single
  parent but fixed for all); `power_scale` needs D ≥ 32 and b ≥ 32⁵: test it on a sample of parents if that
  fits in ten minutes on the M4 (the largest interval sum of one parent is the diameter of its prefix sums),
  and say so if it does not.
- (f) What of C4.38 §2.3 this is and is not (the record's display (3) and its warning that the maximum over all
  masks may not be taken inside).
- (g) The notes' `check.py` counts (30,128 parent instances in 64 cases; up to 136 maximizing cuts) as far as
  ten minutes allow, with your own code.
- (h) The rules of claim 347, one by one.
Mutants (B all, A at least two): D³ in place of D² on the left; D⁴ ≤ b; 32|h| ≤ D dropped; 4nL⁴ in `weighted`;
the mask per parent (the controls); q = 1; b > B.

## Pull request 350, `phase-intervals` (claim 349: weighted counts in every circular interval, for all parents but few)

Public declarations (namespace `Lumen.PhaseIntervals`; 26 theorems, 13 definitions and 2 structures by a count):
`modes`, `fourier`, `remainder`, `node`, `node_identity`, `zero_line`, `node_upper` (`PIKernel`); `nodesIn`,
`test`, `complement_le`, `few_nodes`, `missed` (`PIArc`); `hits`, `loss`, `cover`, `accumulate`, `node_total`
(`PIUpper`); `one_side`, `discrepancy`, `mode_count`, `mode_bound`, `loss_scale` (`PIDiscrepancy`); `Grid`,
`value`, `score`, `total`, `below_peak`, `digit_mass`, `one_frequency`, `good` (`PIParents`); `bad`, `total_sq`,
`few_bad` (`PIException`); `uniform`, `intervals` (`PIRecord`); `Arc`, `opposite`, `controls`, `closed_upper`
(`PIEndpoints`); `brackets`, `all_arcs` (`PIAll`). **As the notes read:** `discrepancy`: for a finite set of
points x_i with nonnegative weights, D ≥ 1 and ρ > 0, the weighted count in every circular interval of length l
differs from l·W by at most (2ρ + 1/D + 8/(Dρ))·W + Σ_{0<|k|≤D} |F_k|; `uniform` (`Grid`; 0 < D, 32D ≤ P,
P⁵ ≤ b, ρ, η > 0): a set E of parents with P²·#E·η² ≤ 256·D²·B outside which, for all cuts u ≤ v ≤ b and all a
and l in [0, 1], |hits − l·Σw| ≤ (loss D ρ + η)·b; `intervals`, `all_arcs` (T ≥ 1, (32T⁴)⁵ ≤ b ≤ B, B/8 ≤ A,
A + n ≤ B, a fixed mask with 0 ≤ w_r ≤ 1): a set E with 4T²·#E ≤ B and the error at most 12b/T elsewhere, at
once for every digit subinterval and every circular interval, with arbitrary values at the endpoints (`Arc`).

Points beyond the nine:
- (a) **`discrepancy`, as printed**: derive it on paper from the finite Fejér smoother of C4.84 and C4.86 (which
  of their statements, with which hypotheses; `weight D D`; the nodes; the majorant `cover` and the minorant by
  the complement): where 2ρ, 1/D and 8/(Dρ) come from, and whether each is what the argument gives. The
  conventions of `test a l y` and of `Arc a l f` (`Int.fract (y − a)`; the values at the two endpoint classes;
  l = 0, l = 1, l > 1, a outside [0, 1)); wrapping intervals; ties. With your own code in exact rational
  arithmetic for the endpoints: point sets of your choice (a uniform grid, clustered points, the notes'
  521-point grid with D = 512, bound/mass about 0.35612), all intervals with endpoints at the points and between
  them.
- (b) **The signed control** (N = 2(D+1) points i/N with weights (−1)^i): recompute; is nonnegativity a
  hypothesis of the printed statement?
- (c) **`uniform`, as printed**: derive it from `power_scale` of 348 (each of the 2D modes k with 32|k| ≤ P,
  Cauchy-Schwarz over the modes, Chebyshev at η·b): recompute 256·D²·B. **The order of quantifiers, read from
  the printed statement: the mask, D, ρ, η first; then E; then the cut and the arc, so that both may vary with
  the parent. Say so or say what is printed instead.** Integer modes k passed to a real h: the cast. Is the
  error (loss + η)·b against l times the weight of the digit subinterval [u, v), so that for short subintervals
  it says nothing?
- (d) **`intervals`, `all_arcs`**: which D, ρ, η, P are substituted for a given T (the coordinator's guess:
  P = 32T⁴, D = T², ρ = 2/T, η = 1/T; find the real ones in `loss_scale` and `PIRecord`); recompute
  loss + η ≤ 12/T and 4T²·#E ≤ B exactly. From which T does 12b/T say more than the trivial bound, and what is
  the least b then ((32T⁴)⁵ at that T)?
- (e) **Against C4.38 §2.3, sentence by sentence** (lines 173 to 235 of its notes): "all but o(b^j) long
  parents" against #E ≤ B/(4T²) among the parents A + j of the scale B; "any interval of the circle", "uniform
  over the choice of weights, with the exceptional parents allowed to depend on them", "the same in slow units"
  (both q); "a subinterval of the integers 0, …, b − 1" (the cuts); B = b^j with j ≥ 1. Does the contributed
  statement deliver §2.3 in a finite form, and what would still be needed to use it in §2.4 (long parents, the
  thresholds of §2.1 varying with the parent, the count of exceptional parents against the clean long ones)?
- (f) The parent-grid part at small sizes with your own code: `below_peak`, `one_frequency`, `digit_mass`,
  `total_sq` where their hypotheses hold (they do not need the large base); the notes' counts (5,422 arcs,
  3,400 kernel majorants, 2,436 parent subintervals, five scale substitutions) as far as ten minutes allow.
- (g) The rules of claim 349, one by one.
Mutants (B all, A at least two): nonnegativity dropped (the control); `loss` without 8/(Dρ); 2T² in place of
4T²; 6b/T in place of 12b/T; P⁴ ≤ b; E chosen after the arc (is the printed statement the strong one?);
w_r ≤ 2.

## Pull request 352, `first-level` (claim 351: the first level, with no exception)

Public declarations (namespace `Lumen.FirstLevel`; 10 theorems, 1 definition and 1 structure by a count):
`Window`, `sample`, `sized`, `population`, `domain_at`, `curved_mode` (`FLBend`); `control`, `large_scale`
(`FLScale`); `single`, `combined` (`FLMode`); `any_scale`, `first_level` (`FLCount`). **As the notes read:**
`any_scale`: for `Window A b n` (b ≥ 1, b/8 ≤ A, A + max(n − 1, 0) ≤ b), q = 3/2 or 2/3, a positive integer T
and `Arc a l f`: |Σ_{j<n} f(b((A+j)/b)^q) − l·n| ≤ 11n/T + 700·T³·√b; `first_level`: with (700T⁴)² ≤ b the
error is at most 12b/T.

Points beyond the nine:
- (a) **`curved_mode`, `single`, `control`**: derive on paper the bound for one mode h, 1 ≤ |h| ≤ T²: the second
  derivative in j of h·b·((A+j)/b)^q between |h|/(5b) and 16|h|/b on the window (recompute both ends for both
  q, at the closed ends 1/8 and 1); the form of C4.73 that is applied (`Lumen.Second.second_derivative` with
  C = 80 and μ = |h|/b/5: its hypotheses and its bound as printed); `control`:
  4·80·b·√μ + 9/√μ ≤ 350·T·√b: recompute.
- (b) **`combined`, `any_scale`, as printed**: which statement of 350 is used (`discrepancy` with unit weights?
  `closed_upper`, `brackets`?), with which D and ρ (the coordinator's guess: D = T², ρ = 2/T); recompute 11n/T
  and 700T³√b (2T² modes); the window field `point A 1 (n−1) ≤ b` with its natural subtraction: what it says at
  n = 0; A real.
- (c) **`large_scale`, `first_level`**: 700T³√b ≤ b/T from (700T⁴)² ≤ b; 11n/T ≤ 11b/T needs n ≤ b: from where?
  From which T and b does 12b/T say more than the trivial bound n (the coordinator's arithmetic: T ≥ 14 and
  b ≥ (700·14⁴)², about 7·10^14; check it), and from which b does `any_scale` say more at its best T?
- (d) **Against C4.38 §2.2** (lines 146 to 171): the phases {b·g(k/b)} at the fast left endpoints, "also on each
  fixed subinterval of the piece": the windows; are the four cases of the record covered (left piece and right
  piece, fast and slow order: u = t² in [1/4, 4/9] with g = u^(3/2); u = t³ in [8/27, (199/200)³] with
  g = u^(2/3); and the two slow orders, where u = t³ starts at exactly 1/8)? What §2.2 needs beyond it (the
  count of long cells against thresholds that move with the slope; the forbidden digits; the same-pair repeat)
  is not here: say so.
- (e) **The linear control** (q = 1, T = 32, b = (700T⁴)², A = b/8, every index through b: every phase an
  integer, the error on [0, 1/4) equal to 3n/4 > 12b/T): recompute exactly, with the value of f at the endpoint
  class that `Arc` leaves free.
- (f) With your own code: the true error of the count for both q at b up to what ten minutes allow (several
  windows and arcs, ties included: the exact zero phases at b = 64, indices 16 and 8), beside 11n/T + 700T³√b
  at the best T, and beside √b: information on how loose the bound is, not a test within its range.
- (g) The notes' `check.py` counts (288 sums, 768 arc counts, five scale substitutions) with your own code.
- (h) The rules of claim 351, one by one.
Mutants (B all, A at least two): 350T³√b; (700T³)² ≤ b; b/16 ≤ A; q = 1 (the control); 5n/T in place of
11n/T; 6b/T in `first_level`.

## The compile (report `contrib-checks/compile-2027-01-01d/REPORT.md`)

The thirty-three contributed Lean modules of 344, 346, 348, 350 and 352, unmodified, against our Mathlib, on
eventeo in `~/research/compile1228d/`. READ the five `reproduce.sh` (do not run them or any contributed script:
they offer `lake exe cache get` under a variable: never that; those of 348, 350 and 352 offer a `git fetch` of
pull-request heads: never that either; the one of 344 regenerates the extracted statement file from a path
outside the contribution: never that; all five topics are merged and in the working copy). The scan of the
brief's rule 5 over the thirty-three Lean files first, and a check that no new module name collides with one
already built in a folder on the search path you use (count the modules of `sep264/`, `sep330/`, `sep338/` and
the common folder before and after, and say so if a number differs from your last report). Read the import
lines first. **Two files import Mathlib modules by name** (`PPCurve`:
`Mathlib.Analysis.SpecialFunctions.Pow.Deriv`; `GDPoints`: `Mathlib.MeasureTheory.Measure.Lebesgue.Basic` and
`Mathlib.MeasureTheory.Measure.Real`): their compiled files must already exist in our copy; if one does not,
stop and hand back: nothing of Mathlib is built or fetched.

**346, 348, 350, 352** are one chain on `KLMean` (`first-derivative`), `SSBounds` (`smoother-spectrum`) and the
module of `second-derivative` that states `Lumen.Second.second_derivative` (say which module that is and through
which import line `FLBend` sees it). Find where those three were compiled among the folders you may read, compare
their source hashes with the working copy, and build the twenty-six modules in `sep264/` if their closure is
there and no name collides, otherwise in a new folder `sep346/` on a path that sees it; say which and why. Check
from the import lines that the closure holds no `CRRecord` and say so. **344** imports `GRRecord` (338) and
`GSLink` (342): its seven modules go into `sep338/` (path as in the last batch: `sep338/build`, `sep264/build`,
the common folder, the folder of 2026-12-28 read only and last before Mathlib; `sep330/build` not on it). The
extracted statement file that C4.41's closure needs already exists on that machine: it is never regenerated by a
contributed script, never copied into a report folder or off that machine, and the report does not quote it. If
two different modules of one name would be needed on one path, stop and hand back with the facts. Imported built
modules (`KLMean`, `SSBounds`, the second-derivative module, `GRRecord`, `GSLink` and whatever else the files
import): source hashes compared with the working copy. One file at a time under
`flock ~/research/pr-lean.lock`, warnings as errors, each in the foreground with a timeout under ten minutes,
each in a call of its own. Order: `PPCurve`, `PPMotion`, `PPStrip`, `PPTest`, `PPRecord` (346); `WPGram`,
`WPFar`, `WPRow`, `WPPrefix`, `WPIntervals`, `WPBound`, `WPPeak`, `WPScale` (348); `PIKernel`, `PIArc`,
`PIUpper`, `PIDiscrepancy`, `PIParents`, `PIException`, `PIRecord`, `PIEndpoints`, `PIAll` (350); `FLBend`,
`FLScale`, `FLMode`, `FLCount` (352); `GDPoints`, `GDInterval`, `GDRank`, `GDPartition`, `GDCount`, `GDStart`,
`GDRecord` (344) (correct the order if the import lines require it; say so); then `Check346.lean`,
`Check348.lean`, `Check350.lean`, `Check352.lean`, `Check344.lean`: `#check` and `#print axioms` of every public
theorem (19, 25, 26, 10 and 20 by a count: count them yourself and say so if a number differs) and `#print` of
every definition and structure, and besides `#check` of the cited declarations (the namespaces are the
coordinator's guesses: give each with the namespace Lean reports): for 346 `Lumen.KL.first_derivative`,
`Lumen.KL.wave`; for 350 the smoother's `weight` and the statements of `SSBounds` and of `finite-smoothing`
that the nine modules use (name them); for 352 `Lumen.Second.second_derivative` and `point`; for 344
`Lumen.UniformTransfer.event`, `Lumen.Endpoint.normalizer`, `Lumen.GridRows.good`, `wide`, `density`,
`Lumen.GridSize.grid`, `depth`, `minimum`, `prefix_rows`, and C4.41's `prefixCount` (types only).

No example file in this batch (no NOTES ends with a Lean block: say so if you find one). Hold file
`~/research/keep-up.compile-2027-01-01d` first thing; at the end remove it and run
`bash -l ~/research/scripts/off_if_idle.sh`. The report, AT MOST 250 LINES counted with its blank lines, one
section per pull request: one line per file (exit code, warnings, seconds, first 16 hex digits of the sha256,
the full hashes going to the hash lists); versions; axioms (one line if all are subsets of the three standard
ones, every exception by name); **in full as Lean prints them: `Span`, `Curved`, `corr`, `pair` (346); `Data`,
`entry`, `peak`, `weighted`, `power_scale` (348); `Arc`, `Grid`, `hits`, `loss`, `discrepancy`, `uniform`,
`intervals`, `all_arcs` (350); `Window`, `sample`, `any_scale`, `first_level` (352); `fraction`, `discrepancy`,
`proportions`, `start`, `ample`, `continuous_input` (344)**; every other public declaration in one line of
ordinary mathematics (check every index range, floor, natural subtraction, cast, denominator and normalisation
against the printout before writing it); differences from the notes' own accounts. The full printouts of all
are in the logs in any case: say in the report which are only there. Names that occur in more than one
namespace (`discrepancy`, `start`, `band`, `points`, `index`, `piece`, `clean`, `good`, `bad`, `total`, `value`,
`test`, `loss`, `row`, `block`, `entry`, `phase`, `cost`, `domain`, `sample`, `control`, `single`, `combined`,
`uniform`, `intervals`, `weighted`, `whole`, `far`, `pair`): print the namespace wherever you mention one. Never
`lake update`, never `lake exe cache get`, never a `lake build` of Mathlib. Name no other agent's files or work
on that machine, and no other project's files there. If the harness declines the write of the report, the
report is returned as text and not written another way.
