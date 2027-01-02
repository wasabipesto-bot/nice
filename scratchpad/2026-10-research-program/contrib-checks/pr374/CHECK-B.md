# Pull request 374 (`contrib/lumen/split-gap/`, claim 373): referee B

Written 2027-01-02, verdicts fixed 12:25 UTC. Lean not compiled by me; `contrib-checks/compile-2027-01-02b/REPORT.md`
did not exist then: my reading of every statement is from the source text alone. Referee A's files not read.
`FIRST.md` (my derivation) was written at 12:02 UTC, before any line of `SG*.lean` was read.

## Verdict

**PROVED AS STATED**, all thirteen theorems of `SGStrip`, `SGCount`, `SGGuard`, `SGStart` (namespace
`Lumen.SplitGap`), given C4.120 and the recorded chain below it as their sources state them. No error, no gap, no
counterexample. The Lean statements agree with the notes and with the assignment's reading; one reading is
weaker in Lean than the assignment suggests (the square-side bound 1997/2000 is not stated, only 2000/2003 for both
sides). Scan of the four modules for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`,
`extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`: no hit. Nothing suspicious
in the Lean, the notes or the scripts (`reproduce.sh` fetches the project's own pull-request refs and builds;
`check.py` is pure arithmetic).

## The statements, in ordinary mathematics (from the Lean text)

L = `leftEdge` = (2/3 − 1/1000)², R = `rightEdge` = (2/3 + 1/1000)³; `strip x y` = {⌊x⌋₊, …, ⌊y⌋₊} (natural floors).
- `seeds B D` = {e ∈ `clean B D` (C4.114) : B/8 ≤ cubeDigit e, and for e = inl i: squareDigit e + 1 ≤ B·L; for
  e = inr i: B·R ≤ cubeDigit e}. On inl the square digit is the fast label, on inr the cube digit is.
- `in_strip`: x ≤ i ≤ y ⇒ i ∈ strip x y. `strip_bound`: 0 ≤ x ≤ y ⇒ #strip x y ≤ y − x + 2.
- `cube_lower`: B ≥ 10000, e ∈ pool B ⇒ B/8 − 1 ≤ cubeDigit e.
- `nearSquare` = strip(BL − 1, B·4/9), `nearCube` = strip(8B/27 − 1, BR), `bottom` = strip(B/8 − 1, B/8).
  `covering`: B ≥ 10000 ⇒ clean B D ⊆ seeds B D ∪ {e ∈ pool : squareDigit e ∈ nearSquare} ∪ {e ∈ pool : cubeDigit e
  ∈ nearCube ∪ bottom}.
- `cost`: real B ≥ 10000, every finite D ⇒ #clean B D ≤ #seeds B D + B/200.
- `count_seeds`: `threshold` = (700·(10000²)⁴)² = 4.9·10^69 ≤ B and #D ≤ (3/10)B ⇒ B/100 ≤ #seeds B D.
- `InRange B P`: B/8 ≤ P and P + 1 ≤ B (P natural, B real). `Guard q B P Q`: InRange B P, InRange B Q, and
  (q = 3/2 and P + 1 ≤ B·L) or (q = 2/3 and B·R ≤ P). `in_child`: InRange B P, i < b ⇒ InRange (bB) (bP + i).
- `propagate`: Guard q B P Q and `Descendant q B b P Q w D H i` (C4.120) ⇒ Guard q (bB) (bP + i) (bQ + label q B b P Q i).
- `guard_slope`: Guard q B P Q, 0 < B, P ≤ x ≤ P + 1 ⇒ slope q (x/B) ≤ 2000/2003 (the closed unit; q forced to
  3/2 or 2/3 by Guard).
- `gap1000`: Guard q B P Q, B ≥ 100000, `Portion q B P Q w` ⇒ 1000(localSlope q B w + 16/B) ≤ 1000 − 1, i.e. C4.120's
  K-condition at K = 1000 (localSlope = slope at w.lo/B, the slope `branching` uses).
- `exponent`, `fastIndex`, `slowIndex`, `spanAt`: inl ↦ (3/2, squareDigit, cubeDigit, sq); inr ↦ (2/3, cubeDigit,
  squareDigit, cb). `initial_portion` (Band, B ≥ 10000, i ∈ successful ⇒ the chosen span is a Portion with its two
  digits), `start_pool` (the same on the whole pool, real B ≥ 10000).
- `start_seeds`: natural b with 10000 ≤ b, e ∈ seeds b D ⇒ Guard (exponent e) b fast slow, Portion (exponent e) b fast
  slow (spanAt b e), fast ≠ slow, fast ∉ D, slow ∉ D.

## Q1. Proved as stated?

Yes, each of the thirteen, on every case I computed. My own programs (`B/pool.py`) rebuild C4.112's `Long`, C4.113's
unit ranges and C4.114's pool and labels from the definitions, with labels, cutoffs and slope caps decided in exact
rationals and the geometric tests at 60 digits (least margin printed per scale; exact integral heights at integral
unit starts decided by integer identities). Scales: B = 10000, 10001, 10004, 10007 (8 ∤ B for the last three),
20001/2 and 314159/10 (non-integral), 100000, 100006, 108000 (whole pool each); 9·10⁶ and 2.7·10¹⁰ (windows of 240
units at the two cutoffs, where BL resp. BL and BR are integers). Results (`B/m4-runA.out`, `m4-runB.out`,
`m4-run2.out`): fast label = unit index on every pool element; cube < square < B; both columns injective; every
discarded element lies in the strip its reason names (uncovered 0); each strip within width + 2; `cost` at D = ∅
(the worst D, since clean \ seeds ⊆ pool \ seeds with equality at D = ∅) holds with discarded/B ≤ 0.002699;
`start_seeds` on all 6,183 to 67,408 seeds of each scale: Guard, the seven Portion fields, distinct labels, the cap
on the closed unit, no failure; `gap1000` at B ≥ 10⁵ with max 1000(a + 16/B) = 998.6497 (10⁵), 998.5022 (2.7·10¹⁰,
where a seed has lo = P = BR exactly and slope exactly 2000/2003). `propagate` on the actual child update: for 7
extreme seeds per scale (the last retained square units, the first retained cube units, the least cube labels, the
largest slow label) every unit of the inward cut at scale B² was tested: 46,193 to 46,269 cut units (33,462 to
33,897 long) at B ≈ 10⁴ and 461,950 (334,659 long) at B = 10⁵; the slow offset s lies in [0, b) (range seen 0 to
9990), the child span inside b·w, the child Guard and the child cap hold on every one. `count_seeds` has no content
below 4.9·10^69 and was not tested as such (its two inputs were: `cost` here, C4.114's `clean_count` is recorded).

## Q2. Is the object the record's object?

The seeds are C4.114's pool elements (one chosen long portion per whole fast unit), not new objects; the labels are
the actual floors (C4.114 `allowed`). The slope tested is C4.120's `localSlope` (at lo) and the closed unit, as the
record's §2.1 "use the slope at any point of the parent". The cut is not the record's: the record omits parents
with |t − 2/3| ≤ b^(−1/2) at each level; here a fixed band, in x/B: (L, R) plus whole-unit rounding, i.e. t within
1/1000 of 2/3 up to one unit, is removed once at level one. Narrower (more removed) and a different mechanism; the
later levels inherit the trim through nesting (children lie in [bP, bP + b) and [bQ, bQ + b)).

## Q3. Hypotheses, whether they hold together, and the record's parameters

As printed in the source: `cost` 10000 ≤ B (real); `count_seeds` threshold ≤ B, #D ≤ 3B/10; `start_seeds` b : ℕ,
(10000:ℝ) ≤ b; `propagate` Guard and Descendant (any b, B, w, D, H, i); `guard_slope` Guard, 0 < B (redundant:
Guard gives B ≥ 8/7), P ≤ x ≤ P + 1; `gap1000` Guard, 100000 ≤ B, Portion with the same P, Q. All hold together
(instances above). In the chain every later scale is b^j ≥ b ≥ (32T⁴)⁵ ≥ 1.2·10^103 (C4.120's `branching`), far
above 10⁵; the first-level count needs C4.113's 4.9·10^69. The record's C4.38 §2 gives "b sufficiently large at
fixed T", which covers both.

## Q4. Constants, with mutants that must fail (exact instances in `B/arith.out`, `B/mutant_gap.out`)

Recomputed: (3/2)√L = 1997/2000 and (2/3)R^(−1/3) = 2000/2003 exactly (2000² − 1997·2003 = 9 > 0, so 1997/2000 is
the smaller); strip widths 4/9 − L = 3997/3,000,000, R − 8/27 = 4,006,003/3·10⁹; loss bound cB + 9 with c =
8,003,003/3·10⁹ ≈ 0.0026677; cB + 9 ≤ B/200 iff B ≥ 3858.80 (room 14.32 at B = 10000); 0.015 − 1/200 = 1/100 exactly;
`gap1000` holds for every slope ≤ 2000/2003 iff B ≥ 32,048,000/997 ≈ 32,144.43 (square side alone: B ≥ 32,000).
Mutants: (M1) `strip_bound` with +1: fails at x = 1/12, y = 1 (two integers, 11/12 + 1 < 2). (M2) `gap1000` at
B ≥ 32000: fails on an explicit guarded Portion, B = 9525/R ≈ 32,002.65, P = lo = 9525 = BR, Q = 14266, slope
exactly 2000/2003: 1000(a + 16/B) = 999.0022 (21 such portions in [32000, 32145)); at B ≥ 32145 it holds (room).
(M3) square side with P ≤ BL in place of P + 1 ≤ BL: `guard_slope` fails at B = 10000, P = 4431, x = 4432 (slope
above 2000/2003): the "+1", the whole closed unit, is needed. (M4) child digit i = b (outside the half-open radix
range): Guard fails at B = 10000, P = 4430, b = 2 (and s = b at Q = 9999). (M5) cube side with 1997/2000: fails
at B = 100006, P = 29765, and on the actual seed at B = 2.7·10¹⁰ (slope exactly 2000/2003). (M6) K = 667 in place
of 1000: the K-condition fails at that seed; K = 668 holds; the cap admits exactly K ≥ 2003/3 as B grows.
(M7) `cost` with B/400: fails at B = 10004, D = ∅ (27 discarded > 25.01). Room, not passes: (M8) dropping the
cube ≥ B/8 requirement: never bites (0 discards by `bottom` at every scale), and on paper cannot: a square-side
pool unit with cube digit ⌊B/8⌋ < B/8 would need the witness r = 0 with frac(Y(0)) ≥ 1/2 (height ≥ B/8 + (3/4)δ,
δ = ⌈B/4⌉ − B/4), while `Long` at r = 0 needs frac ≤ 1 − a·d(a) ≤ 0.4675; a crossing witness gives label ≥ ⌈B/8⌉.
The bottom strip only costs 3 in the budget. (M9) `start_seeds` for non-integral real b: holds (square labels on
the cube side are below (199/200)²b + 1 < b − 1); integrality is a convenience of the proof (squareDigit < b ⇒ +1 ≤ b).

## Q5. The rules of claim 373, one by one

"Check both orientations by exact endpoint comparisons and finite offset counts": done (both sides, all units).
"including integral cutoffs": BL integral at 9·10⁶ and 2.7·10¹⁰, BR integral at 2.7·10¹⁰; the boundary units
P + 1 = BL and P = BR are long, retained, guarded, at the exact cap. "a nonintegral b/8": B = 10001, 10004, 10007,
20001/2, 314159/10; no failure. "untrimmed split controls where the gap fails": at B = 10⁵, 267 split-discarded pool
units break the cap at the unit end, 265 at lo, 205 break 1000(a + 16/B) ≤ 999 at lo (108,000: 289, 288, 221).
"Stop the uniform claim if either slope bound fails anywhere on the retained spans": no failure (exact, closed
unit). "the label or normalized interval bounds do not propagate under the actual child update": they propagate
(Q1). "or the loss exceeds 0.005b at the stated threshold": the strip bound at 4.9·10^69 is 0.0026677b (exact
integers, `B/controls.out`); observed loss ≤ 0.002699b. No rule triggered.

## Q6. The controls of `check.py` (read, not run), recomputed from the notes' description with my own integer code

487,540 whole fast units at the six scales ≤ 216,000; 1,475 removed by the trim; 3 integral cutoffs among ten
scales; 8 untrimmed split units above the cap (27 | B, slope exactly 1 at the split end); 2,160 extreme child
updates, all guarded; the three-strip budget at all ten scales (total/B from 0.0033 at 10⁴ to 0.0026677). All
reproduced (`B/controls.out`). Note: these are label-range controls, independent of which units are long; my pool
runs show that near the split the long units are all or none depending on B mod 27 (the phase is nearly
stationary at slope one): 0 discards at B = 10000, 10007, 20001/2; 26 to 289 elsewhere.

## Q7. Differences from the recorded text

(i) Fixed trim of width 1/1000 in t at level one in place of |t − 2/3| ≤ b^(−1/2) at every level: **narrower**
(more removed, paid once, nothing removed later). (ii) Loss ≤ B/200 from C4.114's 0.015B, leaving B/100 against
§2.2's 0.007b: **explicit constant**. (iii) Slope range of guarded nodes [2/3, 2000/2003] against [2/3, 1]:
**narrower**. (iv) `count_seeds` from 4.9·10^69, `gap1000` from 10⁵: **explicit constant**. No error.

## Q8. What the record may state, and what not

May: for real B ≥ 10000 and every finite D the seeds lose at most B/200 of C4.114's clean pool, so #seeds ≥ B/100
for B ≥ 4.9·10^69 and #D ≤ 3B/10; for natural b ≥ 10000 each seed is a C4.120 `Portion` with distinct labels outside
D and a `Guard`; the guard passes to every C4.120 `Descendant` at scale bB; a guarded node's closed fast unit has
slope ≤ 2000/2003, so for B ≥ 10⁵ C4.120's K-condition holds with K = 1000 at every level. Must not: a count of
exceptional rows, the history bound, a count at depth above one, content of `count_seeds` below 4.9·10^69, the
record's shrinking strip, anything on conjecture 4 (open).

## Q9. Anything that should stop the recording

Nothing. One slip outside the mathematics: `reproduce.sh` ends with `python3 -B check.py` after `cd` into the
Mathlib checkout, where `check.py` is not; as written that last step would not find the file.

## Point 1. Derive first

`FIRST.md` derived: the two caps, the K = 1000 threshold (32,144.43 and 32,000), the propagation as pure integer
arithmetic with i, s < b, the three strips (and that the b/8 strip and the upper ends need no strip or only one
element), loss ≈ 0.0026677b + const ≤ b/200 from b ≈ 4000. The contribution matches; differences: it uses 2000/2003
for both sides (I had 1997/2000 on the square side), its strips are generous (upper end B·4/9, lower 8B/27 − 1),
constant 9 where mine was 6 to 9.

## Point 2. Every end statement from the Lean text

See "The statements". Natural floors in `strip` (x ≥ 0 is a hypothesis of `strip_bound`, met: BL − 1, 8B/27 − 1,
B/8 − 1 ≥ 0); closed Icc counts; all cutoffs weak (≤); `InRange` asks P + 1 ≤ B, not P < B; `label` of C4.118 is a
natural subtraction, but `propagate` uses only `Descendant.second` (label < b); the Guard side condition is on the
fast label only; `guard_slope` covers the closed unit [P, P + 1]; b : ℕ cast to ℝ in `start_seeds` and in the
scale bB of `propagate`. No difference from the notes' wording.

## Point 3. Constants and thresholds

Q4. Content: `cost`, `start_seeds`, `propagate`, `guard_slope` hold and say something from B = 10000 (tested there);
`gap1000` from 10⁵ (true from 32,144.43); `count_seeds` no content below 4.9·10^69 (inherited from C4.113).

## Point 4. Tests

Q1 and Q5: both powers (q = 3/2 square fast, q = 2/3 cube fast), both ends of each range, integral cutoffs, the
exact cap, non-integral B and b/8, one integral cut end at B = 10000 (b·r an integer, computed exactly).

## Point 5. Changes that must fail

Q4: seven fail exactly (M1 to M7), two hold with room (M8, M9).

## Point 6. The controls of `check.py`

Q6: all five counts reproduced.

## Point 7. Against C4.38 §2, sentence by sentence

§2.4, "For within-pair repeats, omit parents meeting |t − 2/3| ≤ b^(−1/2), numbering O(1 + b^(j−1/2))": replaced by
the fixed first-level trim plus C4.119's K-condition, which `gap1000` discharges at K = 1000 for every guarded
portion at every scale. "Elsewhere |(t² − t³)'| ≫ b^(−1/2)": not used; the repeat bound is C4.119's. §2.2,
"Dropping the O(1) cells at the outer ends and the split": here about 0.0027b units at the split are dropped, paid
from C4.114's surplus. §2.4 last paragraph, "at each of the fixed number of steps": the guard's persistence is the
bookkeeping that lets one K serve every step. §2.1's a = min(3t/2, 2/(3t)): bounded by 2000/2003. Objects: d(a),
p_a, the orders fast/slow and the alphabet (any finite D) unchanged; windows are whole units. Not delivered (as the
notes say, and as I find): the count of exceptional rows over the tree, the history bound 1000(K + 2#H) ≤ b, any
count at depth above one, a measure statement, the input of C4.106.

## Point 8. The rules of the claim

Q5: all met; none narrowed.

## Point 9. What the record may state, in at most ten lines

In Lean (contributed, pull request 374): from C4.114's clean pool, a fixed first-level trim of the units within
1/1000 in t of the split (square side P + 1 ≤ B(2/3 − 1/1000)², cube side B(2/3 + 1/1000)³ ≤ P) and cube label ≥ B/8
costs at most B/200 for every finite D and real B ≥ 10000, leaving ≥ B/100 seeds for B ≥ 4.9·10^69, #D ≤ 3B/10;
for natural b ≥ 10000 every seed is a C4.120 `Portion` with distinct labels outside D and a `Guard` (both labels in
[B/8, B − 1], the side cutoff at scale B); `Guard` passes to every C4.120 `Descendant` at scale bB; on a guarded
closed unit the slope is ≤ 2000/2003, hence C4.120's K-condition with K = 1000 for every guarded portion at B ≥ 10⁵.
Given C4.120 and C4.107 to C4.114. Not: exceptional rows over the tree, the history bound, counts at depth above
one, content of the count below 4.9·10^69; conjecture 4 is open.

## The specific points of the assignment's paragraph

- Caps: square side 1997/2000, cube side 2000/2003, at every point of the closed unit (monotone slope, the
  decisive end exactly equivalent to the cutoff) and at lo (inside the unit). Lean states 2000/2003 for both.
- The three strips cover every discarded element (Lean `covering`; my pool: uncovered 0). No strip is needed for
  the square label's lower bound (square > cube ≥ B/8, C4.114 `digits`) or for an upper boundary (square < b from
  `digits`, b natural; fast labels below 4b/9 and (199/200)³b). The b/8 strip is vacuous in fact (M8).
- Strip counts with floors on both ends: `strip_bound` exhaustive on 26,796 rational pairs (denominators ≤ 12),
  sup of count − width seen 23/12; at integral ends (2.7·10¹⁰) the count is width + 1.
- `Guard`'s range = `Row`'s (B/8 ≤ A, A + 1 ≤ B) and `Cell`'s; closed under the child update for every i < b and
  every slow offset below b (Lean `in_child`, `propagate`; tested at extremes and on about 469,000 actual long children).
- `seeds` ⊆ pool keeps both columns injective (restriction; not restated in Lean). `fastIndex` is injective on
  each side's seeds but the two sides' fast-label ranges overlap ([⌈8B/27⌉, ⌊4B/9⌋)); a later family must stay in
  one orientation (376 does). `start_seeds` needs b integral only for squareDigit + 1 ≤ b (M9: room).
- Against the record: the trim pays ≤ b/200 once (asymptotically 0.0026677b, 18 % of 0.015b); later levels pay
  nothing for the split, and K is fixed at 1000 for all depths, instead of K ≈ √b matching a shrinking strip.

## Imported statements relied on (taken as given, hypotheses discharged as noted)

C4.114: `pool`, `clean`, `sq`, `cb`, `squareDigit`, `cubeDigit`, `digits` (B ≥ 10000, e ∈ pool), `unique_labels`
(B ≥ 10000), `banned` (injectivity on the pool), `clean_count` (threshold ≤ B, #D ≤ 3B/10), `large`, `bounds`
(Band, B ≥ 10000, i ∈ successful), `block`, `other`. C4.113: `successful`, `start`, `squares`, `cubes`, `Band`,
`full_piece`, `rounded` (B ≥ 20), `threshold`, `square_cube`, `sq_slope`, `cb_slope` (x > 0). C4.112: `subunit`,
`Cell`, `signed_gap` (x, t ∈ [1/8, 1], met by InRange and L, R ∈ [1/8, 1]), `slope`, `height`. C4.107: `domain`.
C4.118: `label`, `fast`. C4.120: `Portion`, `localSlope`, `from_inside`, `Descendant` (fields `first`, `second`).
None found false or empty. Without C4.114's `clean_count` only `count_seeds` falls.

## What I could not check

The Lean elaboration (not compiled by me; no compile report yet). `count_seeds` within its range (4.9·10^69). The
imported statements' proofs. Pool runs only to B = 108,000 in full (windows at 9·10⁶ and 2.7·10¹⁰).

## Files (all in `contrib-checks/pr374/B/`)

`FIRST.md`; `arith.py` → `arith.out` (caps, thresholds, strips, propagation, M1, M3, M4, M5); `mutant_gap.py` →
`mutant_gap.out` (M2, M6); `controls.py` → `controls.out` (Q6); `pool.py`, `run.sh`, `run2.sh` → `m4-runA.out`,
`m4-runB.out` (earlier `pool.py`: one spurious `bottom` failure at B = 108000, an exact identity decided numerically,
and an oversized 2.7·10¹⁰ window, both fixed), `m4-run2.out` (present version; 10000, 108000, both windows: 0 failures).

## Rule breaches of my own

(1) The first M4 batch (two processes) ran about ten minutes, over my estimate, because of the window bug; I
stopped the mis-sized process by its recorded PID. (2) The ssh call exceeded its limit; the harness moved it to
the background and wrote an output file under /tmp here; I deleted it. (3) Two in-place text edits (of my script
and of this report) used python3 here without a load reading in the call just before (last readings 0.06 to 0.23).
Nothing of mine is left running on either machine.
