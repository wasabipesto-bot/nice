# Clerk note 190 (2027-01-02, after round 189): pull requests 344, 346, 348, 350 and 352 checked (entries C4.106 to C4.110): the start of C4.41 §5 (1) on the shifted grid follows in Lean from a lower bound in continuous measure, with an explicit discretisation error (a fourth conditional step of the assembly: the continuous bound and the one-step increments stay hypotheses); and four finite steps towards the written positive start of C4.38 §2 are in Lean: the correlation of two digit columns along parents, the mean square of the weighted digit sums over parents for one fixed mask, the weighted count of phases in every circular interval for all but few parents of one scale, and the first sentence of §2.2 (the first-level phases in every arc, no exceptional index); the positive start itself is not in Lean; three of the five have no content at any reachable size

From the research coordinator. One recorder round, dry run only, as always. Take every date and time from
`date -u` in the same call (the date is 2027-01-02). Sources (read them whole before writing):
`contrib-checks/pr344/CHECK-A.md` (207 lines), `CHECK-B.md` (248); `contrib-checks/pr346/CHECK-A.md` (235),
`CHECK-B.md` (205); `contrib-checks/pr348/CHECK-A.md` (219), `CHECK-B.md` (249); `contrib-checks/pr350/CHECK-A.md`
(250), `CHECK-B.md` (202); `contrib-checks/pr352/CHECK-A.md` (238), `CHECK-B.md` (246);
`contrib-checks/compile-2027-01-01d/REPORT.md` (244 lines; recorded by the coordinator from the compile agent's
returned text, with a note on its line 3); `contrib-checks/ASSIGNMENTS-2027-01-01d.md`; the contributions
`contrib/lumen/grid-start/`, `parent-phases/`, `weighted-parents/`, `phase-intervals/` and `first-level/` in the
public working copy (read only); the entries C4.38, C4.41, C4.72, C4.73, C4.84, C4.86, C4.97 and C4.103 to C4.105;
C4.38's text §2 and §3 whole (`contrib/lumen/full-heads/NOTES.md`, lines 79 to 339). The findings are posted on
the five pull requests (2027-01-02). Where this note and a report differ, follow the report and say so in your
hand-back. Round 189 is published; the public repository is at `785d5833`; `PUBLIC/OPEN.md` and
`PUBLIC/publish.py` were edited by the coordinator at about 23:53 UTC on 2027-01-01 (1(e), the end of target B's
step on the assembly, the exclusion lines of this batch): read them fresh. `JOURNAL.md` has the head entry
"2027-01-01: daily cycle 53" with bullets already there; there is no head entry for 2027-01-02 yet.

**The entry numbers.** 344 is C4.106, 346 is C4.107, 348 is C4.108, 350 is C4.109, 352 is C4.110. (A report that
writes another label is guessing; these are the numbers. Where the reports say "346", "348" or "350" for what a
later link is given, the record says C4.107, C4.108 and C4.109.)

**What is new in kind.**
(1) **C4.106 (344), the start on the shifted grid from a bound in continuous measure.** For every natural b ≥ 1
and T ≥ 0, finite alphabet Z, real shift ξ and real N > 0, with E the clean joint digit event of C4.97 at depth T
on [1/2, 199/200): E is Lebesgue measurable (proved, not assumed) and the number of good grid points (j + ξ)/N
differs from N·vol(E) by at most 2b^T − 1 (`discrepancy`); for N ≥ 5 the proportion of good points among the
window's points differs from vol(E)/(99/200) by at most 8b^T/N (`proportions`); hence, for Z ⊆ {0, …, b−1} with
2T ≤ #Z, a continuous lower bound 2α with 8b^T ≤ αN gives the normalised start α on the grid, in the shape C4.104
and C4.105 assume, word for word (`start`); `ample` is the size condition at the sizes of C4.105; and
`continuous_input` is C4.105's `prefix_rows` with its start on the grid replaced by the continuous lower bound
2α ≤ `fraction b (depth δ) Z` for every Z ⊆ {0, …, b−1} with at least 7s digits. This delivers claim 343.
(2) **C4.107 (346), two digit columns along parents.** For reals b, B > 0, h ≠ 0, q = 3/2 or 2/3, 0 ≤ r < s ≤ b
with 32|h|(s − r) ≤ B, B/8 ≤ A, A + n ≤ B and m = bB: the sum over n consecutive parents j of
e(h·m·((b(A+j)+s)/m)^q) times the conjugate of the same with r has absolute value at most 10B/(π|h|(s − r))
(`pair`, under `Span`). Exact curved phases, no linearisation, the first level B = b included. Given C4.72
(`Lumen.KL.first_derivative`). This delivers claim 345.
(3) **C4.108 (348), the weighted digit sums in mean square over parents, one fixed mask.** For natural D, b, n,
reals q, A, B, h and complex w_r with q = 3/2 or 2/3, |w_r| ≤ 1, 1 ≤ |h|, 32|h| ≤ D, D⁵ ≤ b ≤ B, B/8 ≤ A,
A + n ≤ B, with P_j the largest of |Σ_{a≤r<c} w_r·e(h·m·((b(A+j)+r)/m)^q)| over cuts 0 ≤ a ≤ c ≤ b chosen per
parent: D²·Σ_{j<n} P_j² ≤ 64·B·b² and D²·ε²·#{j < n : εb ≤ P_j} ≤ 64·B for every ε > 0 (`power_scale`). The
weights are fixed before the parents; the cut is inside the maximum. Under `Data` (L ≥ 1, 32|h|L² ≤ B):
`weighted`, at most 8nL⁴ + 56·⌊b/L²⌋²·B·L³, from the inner `far` (5B/L), `row` (7BL), `whole` (7BL³). Given
C4.107 (`pair`, used in `far` only). This delivers claim 347.
(4) **C4.109 (350), phases in every circular interval, for all but few parents of one scale.** `discrepancy`:
for nonnegative weights, 0 < D, ρ > 0, 0 ≤ l ≤ 1, |hits − l·W| ≤ (2ρ + 1/D + 8/(Dρ))·W + Σ_{0<|k|≤D}|F_k|.
`uniform` (under `Grid`: one mask 0 ≤ w_r ≤ 1; 0 < D, 32D ≤ P, P⁵ ≤ b ≤ B, ρ, η > 0): there is E ⊆ {0, …, n−1}
with P²·#E·η² ≤ 256D²B such that for every parent outside E, every cut and every arc the weighted count differs
from l times the weight of the cut by at most (2ρ + 1/D + 8/(Dρ) + η)·b. `intervals`, `all_arcs` (T ≥ 1,
(32T⁴)⁵ ≤ b): 4T²·#E ≤ B and error at most 12b/T; `Arc` leaves the values at the two endpoint classes free. E is
chosen before the cut and the arc, which may vary with the parent. Given C4.108 (`power_scale`, first clause) and
the finite smoother of C4.84 and C4.86. This delivers claim 349.
(5) **C4.110 (352), the first sentence of C4.38 §2.2.** For reals A, b and natural n with 1 ≤ b, b/8 ≤ A,
A + (n − 1) ≤ b (`Window`), q = 3/2 or 2/3, natural T ≥ 1 and every arc of length l ∈ [0, 1]: the count of the
phases b((A+j)/b)^q, j < n, in the arc differs from l·n by at most 11n/T + 700T³√b (`any_scale`), and by at most
12b/T once (700T⁴)² ≤ b (`first_level`). No exceptional index. Given C4.109 (`discrepancy` with unit weights,
D = T², ρ = 1/T, and `brackets`), C4.107 (`powers`, `along`, `Curved`, `domain`), C4.72 and C4.73
(`Lumen.Second.second_derivative`, C = 80, μ = |h|/(5b), M = b). This delivers claim 351.

**Limits that must stand beside every sentence on them:**
(a) **C4.106's `continuous_input` is conditional**: the continuous lower bound (the positive start of C4.38 §2,
written only) and the one-step increments on the wide window remain hypotheses, and both are open. Its L is the
floor of C4.105; it is not composed with `rectangle` of C4.103. It says nothing below b > 2^12800 (the threshold
of C4.105); `ample` nothing below s of about 160,000. The three finite statements (`discrepancy`, `proportions`,
`start`) are unconditional, have content at small sizes and were tested there (more than 47,000 exact instances
between the two referees; take each count from the report that has it). Only the lower bound of the record's
"bounded above and away from zero" is delivered; the recorded links use no more.
(b) **C4.107 is one pair of columns at short separation**: no weights, no maximum over digit intervals, no
interval of the circle, no exceptional set; it is no sentence of C4.38 §2.3 and not the record's route there. At
the first level it covers only s − r ≤ b/(32|h|). It has content within reach (below the trivial n from B of
about 117) and was tested there by both referees (largest ratio about 0.449).
(c) **C4.108's `power_scale` has no content at any reachable size**: 32|h| ≤ D forces D ≥ 32, so b ≥ 32⁵ =
33,554,432, and it is below the trivial bound only for n > B/16 (more than 7·10^13 terms at the smallest
instance); it was looked at on a few sampled parents only, which says nothing about the sum. `weighted` beats its
trivial bound from L = 57, `saving`/`exceptional` from L = 74: not reached. The inner `far` (from L = 6), `row`
and `whole` (from L = 9) have content at computable sizes and were tested there. **One weight sequence, fixed
before the parents**: with a mask that follows the parent the bound fails (the two controls; inside the
hypotheses from D = 32 for the complex one, from D = 49 for the quadrant lower bound). The exceptional count is
against B, not against n. |h| ≤ D/32.
(d) **C4.109 has no content at any reachable size**: 12b/T is below the trivial bound only from T = 13, b ≥
(32·13⁴)⁵ ≈ 6.4·10^29; `uniform` only near D = 147, P = 7,543, b ≈ 2.4·10^19; the factor of `discrepancy` is
below one only from D = 66. The error is absolute against b, not relative to the weight of the cut. One mask,
fixed first; E depends on it; not one E for all masks, nothing for a mask per parent. **The rule of claim 349 on
the exceptional cost at fixed tolerance is met by `uniform`** (P = ⌊b^(1/5)⌋: #E = O(B·b^(−2/5))), **not by
`intervals`/`all_arcs` as printed** (#E ≤ B/(4T²), of order B at fixed T; both go to zero with T growing).
(e) **C4.110 has no content at any reachable size**: `first_level` beats the trivial n only from T = 14,
b = 723,136,637,440,000; `any_scale` at its best T from b of about 1.03·10^14; on the record's four pieces from
5.4·10^15 to 3.2·10^20. The error is absolute. It is the first sentence of §2.2 only. The rate O(b^(7/8)) with
T = ⌊(b/490000)^(1/8)⌋ is on paper in the notes, not a Lean theorem.
(f) **In C4.107 to C4.109 the range of parents is B/8 ≤ A**: the record's slow parent ⌊b^j/8⌋ lies below it when
8 does not divide b^j (one parent; the notes of 346 charge it on paper, not in Lean; in C4.109 it can be counted
in E). In C4.110 the slow left piece starts at exactly 1/8, which the closed domain allows.
(g) **NOT in any of them:** the positive uniform start in continuous measure (C4.38 §2 as a whole): its §2.1
(the long cells and the thresholds that move with the slope; claim 353 is on the thresholds of §2.1 and §2.2),
the rest of §2.2 (the count of long cells, the forbidden digits, the same-pair repeat), the passage from C4.109
to §2.4 (which parents are long and their count against the exceptional set, finitely many masks and both orders
by a union, the boundary cells) and the induction of §2.4; the one-step estimate on the wide window
[1/2, 199/200) for alphabets with 7s of 10s digits (C4.96 has it on [1/2, 3/4)); hence the lower count, the count
of heads, the assembly as a whole (C4.36 §8, C4.41), (b), (Q), Theorem TZ, (X); an effective threshold at a
reachable size; a reading by a person. Conjecture 4 is OPEN and nothing here bears on it.

**Order of the entries in `EXPERIMENTS.md`** (newest first): C4.110, C4.109, C4.108, C4.107, C4.106, then C4.105.

**After this round.** Claimed: issue 353 (acknowledged by the coordinator on 2027-01-01; open; no pull request).
Under check: nothing. In work here: nothing. Pull requests 46 to 352 are checked and recorded; every claim up to
issue 351 was delivered and is closed.

## The five entries (each above the one before; the form of C4.102 to C4.105)

For each entry give, in the form of the last entries: **Source** (the pull request, its folder, NOTES.md, the Lean
modules by name, check.py and reproduce.sh read and not run; merged 2027-01-01; the claim issue, closed as
delivered); **Statement** (from the compile report's section on that pull request: the definitions and the end
statements in full as Lean prints them, the other theorems in ordinary mathematics; the counts 20/19/25/26/10
theorems and 6/12/7/15/2 definitions and structures for 344/346/348/350/352; 7/5/8/9/4 modules; axioms: exactly
the three standard ones on all 100); **What it stands beside** (both referees); **Level**; **Points for the
record** (from the reports; take each figure from the report that has it); **Must not state**; **Rule slips** (log
line only: as the last section of each report states them). What follows names, per entry, what must be there.

### C4.106 (pull request 344, `contrib/lumen/grid-start/`, namespace `Lumen.GridStart`; claim 343)

- **Heading**, in the form of C4.105's: Conjecture 4, the start of C4.41 §5 (1) on the shifted grid from a lower
  bound in continuous measure, with the discretisation error 2b^T − 1 of the clean digit event of C4.97, in Lean,
  given C4.97, C4.104 and C4.105; the link to the prefix count conditional: the continuous bound and the one-step
  increments are hypotheses; nothing below b > 2^12800.
- **Stands beside:** C4.38 §3 (the discretisation it names) and C4.41 §5 (1); the start hypothesis of C4.104's
  `wide_lower` and of C4.105's `prefix_rows`, word for word.
- **Points:** (i) the event is measurable, proved; the error is below the number of maximal runs (room); (ii)
  `proportions` holds for every N > 0 (N ≥ 5 is not needed; the compile report's remark "for N ≥ 5" is loose for
  `discrepancy`, which asks only N > 0); 4 would do for 8; (iii) `2·depth δ ≤ s` is needed in `ample` (the exact
  instances of the reports where it fails without it) and is implied by `startBase ≤ b` in `continuous_input`;
  (iv) the least `fraction` over alphabets with 7s of 10s digits, exhaustive and certified, at (b, T) = (10, 1),
  (10, 2), (20, 1), (20, 2) (the four figures of the reports); (v) mutants: 2b^T − 2 fails at T = 0; α in place of
  2α in `start` was not found failing in 53,720 instances and is not proved unable to fail; (vi) the controls of
  `check.py` reproduced (1,634 cells, six simultaneous cuts, the endpoint counts, the left-limit control); (vii)
  limit (a) in full; (viii) dependence and what falls; (ix) the compile: built in the folder of C4.103 to C4.105
  with C4.41's compiled closure on the search path read only, as at C4.103 (one of those modules is not in the
  working copy and is not quoted).
- **Must not state:** that the continuous bound or the increments hold or follow; the upper half of "bounded above
  and away from zero"; the composition with `rectangle`; content of `continuous_input` at a reachable size.

### C4.107 (pull request 346, `contrib/lumen/parent-phases/`, namespace `Lumen.ParentPhases`; claim 345)

- **Heading:** Conjecture 4, the correlation along consecutive parents of two digit columns of e(h·m·x^q),
  q = 3/2 or 2/3, at short separation, at most 10B/(π|h|(s − r)), in Lean, given C4.72; one pair of columns, no
  weights, no exceptional set; not a sentence of C4.38 §2.3.
- **Stands beside:** C4.38 §2.3 (the phases m·g((bA + r)/m), m = b^(j+1)), as an ingredient of another route than
  the record's (mean square over the slope, then summation by parts).
- **Points:** (i) `Span` field by field; `first_derivative` used in `estimate` only, step 1, a = 0, δ = z/5,
  z = |h|(s − r)/B; (ii) within reach: the sizes from which it beats the trivial bound (B about 117; b = 128 at
  j = 1, 12 at j = 2, 2 at j = 7), the tests in exact rationals with 60 to 70 digit sums, the largest ratio
  (about 0.449 at b = B = 16384, z = 1/32, q = 2/3), the notes' 0.233 reproduced as 0.2326 at their four check
  points; 416 sums and 869,912 slope samples reproduced exactly; (iii) room in the constant 32: the proof needs
  81/5; the statement holds at 4, fails at 7/2 (q = 2/3) and at 2 (q = 3/2); (iv) mutants: q = 1 fails; (v) the
  diagonal control of `check.py` tests nothing; (vi) limits (b) and (f); (vii) dependence and what falls.
- **Must not state:** weights, intervals of digits or of the circle, an exceptional set, long cells; that it is
  the record's route.

### C4.108 (pull request 348, `contrib/lumen/weighted-parents/`, namespace `Lumen.WeightedParents`; claim 347)

- **Heading:** Conjecture 4, the weighted digit sums of C4.38 §2.3 (display (3) with its summation by parts) for
  the actual phases, in mean square over the parents of one scale with an explicit power saving, one weight
  sequence fixed before the parents and the digit interval chosen per parent, in Lean, given C4.107; no content
  below b = 32⁵ and none within reach of a computation.
- **Stands beside:** C4.38 §2.3, display (3) and the sentence on summation by parts, and the record's warning on
  the order of mask and parent (referee B's sections (i) and (f)).
- **Points:** (i) `Data`, `entry`, `peak` as Lean prints them; the quantifier order; (ii) the route: blocks of L²
  digits, a Gram sum split at distance L (near pairs, at most 2L − 1 per row, at the trivial n ≤ B; far pairs at
  5B/L), an interval as a difference of two prefixes over all ⌊b/L²⌋ blocks; the constants 5, 7, 8, 56, 64 and
  L = D²; a logarithm is given away; (iii) wider than the record (complex weights, real h, every parent index of
  the range, any real B ≥ b; for fixed h the rate 64/D² < 256·b^(−2/5)) and narrower (|h| ≤ D/32; limit (f));
  (iv) limit (c) in full with the sizes; the tests at L = 9, 10, 12 and on the notes' 64 cases and referee B's
  480 further cases, the largest ratios; the sampled parents at D = 32; (v) mutants: q = 1 fails (exact); the
  mask per parent fails; **b ≤ B dropped fails, exact and on paper (referee A: B = 8, A = 1, n = 7, b = 32⁵,
  D = 32, h = 1, the mask conjugate to the phases of parent 0, so P_0 = b and 1024b² > 512b²); referee B reported
  it as room and did not find the instance: follow referee A here** (the coordinator checked the instance against
  the eight hypotheses); D³ on the left, D⁴ ≤ b, 32|h| ≤ D dropped: room not decided; 4nL⁴ in `weighted`: true
  when ⌊b/L²⌋ ≤ 1, not decided beyond; (vi) the controls of `check.py`: 64 cases and 30,128 parent maxima
  reproduced by both; "up to 136 distinct maximizing cuts" came out 137 or 138 (ties between cuts agreeing to
  10^-16: not a quantity of the theorem); the negative controls are on paper in the notes; (vii) dependence and
  what falls.
- **Must not state:** counts of phases in intervals of the circle; anything for long cells or for a mask chosen
  per parent; that it is the record's route; content at a reachable size.

### C4.109 (pull request 350, `contrib/lumen/phase-intervals/`, namespace `Lumen.PhaseIntervals`; claim 349)

- **Heading:** Conjecture 4, a finite form of the weighted sentence of C4.38 §2.3 for the parents of one scale:
  for one fixed mask and all parents outside a set of at most B/(4T²), every digit interval and every circular
  interval, the weighted count of phases is l times the weight up to 12b/T, in Lean, given C4.108 and the finite
  smoother of C4.84 and C4.86; no content below b of about 6.4·10^29 (2.4·10^19 in the general form).
- **Stands beside:** C4.38 §2.3 sentence by sentence (referee B's section 7: what is the same, wider, narrower,
  explicit) and the rules of claim 349 (limit (d), the rule on the exceptional cost).
- **Points:** (i) `Arc`, `Grid`, `hits`, `loss`, `discrepancy`, `uniform`, `intervals`, `all_arcs` as Lean prints
  them; the quantifier order (mask and parameters; then E; then parent, cut, arc); (ii) the substitution D = T²,
  P = 32T⁴, ρ = η = 1/T: the loss 11/T + 1/T² ≤ 12/T with equality only at T = 1, 4T²·#E ≤ B an exact identity,
  256 = 2D·2D·64; (iii) `one_frequency` and `total_sq` need P⁵ ≤ b and the corresponding bound fails below it at
  small sizes (by a factor up to 13); `below_peak` and `digit_mass` do without; (iv) limit (d) in full with the
  sizes; (v) the tests of the inner statements (2,750,000 interval checks, 358,680 majorants and 1,996,842
  triples by referee A; 744,660 arc-value checks and 44,113,680 arc values by referee B) and the largest
  deviation; the 521-point grid gives bound/mass = 547/1536 = 0.356120 exactly; (vi) mutants: nonnegativity
  dropped fails (the signed control); l ≤ 1 dropped fails; the loss reduced to the remainder alone fails; the
  loss without 8/(Dρ) is room (a Selberg–Vaaler majorant, cited by the referees and not re-proved here); 2T² for
  4T² and E after the arc are weaker; 6b/T, P⁴ ≤ b, w_r ≤ 2 not decidable within reach; (vii) what is still
  needed before §2.4 (referee B's point (e)); (viii) dependence and what falls: the modules use no statement of
  the spectral-bounds module of C4.86 itself, only `line`, `tent`, `tent_bounds`, `complex_weight` and the
  smoother's `weight`, `mass_one`, `nonnegative`, `tail`, `outside`, `Far`; referee B also names C4.74's kernel.
- **Must not state:** that §2.3 is usable in §2.4 as it stands; that the error is relative to the weight of the
  cut; one E for all masks; content at a reachable size; the positive start.

### C4.110 (pull request 352, `contrib/lumen/first-level/`, namespace `Lumen.FirstLevel`; claim 351)

- **Heading:** Conjecture 4, the first sentence of C4.38 §2.2 with explicit constants: the first-level phases
  b((A+j)/b)^q, q = 3/2 or 2/3, in every circular arc and on every window, count l·n up to 11n/T + 700T³√b, and
  up to 12b/T once b ≥ (700T⁴)², no exceptional index, in Lean, given C4.109, C4.107, C4.72 and C4.73; no content
  below b of about 10^14.
- **Stands beside:** C4.38 §2.2, its first sentence, for all four cases of the record (both pieces, fast and slow
  order), and C4.73's `second_derivative` hypothesis for hypothesis.
- **Points:** (i) `Window` and `point` (`Lumen.KL.point`) as Lean prints them; (ii) the substitution (unit
  weights, D = T², ρ = 1/T) and the constants 11, 12, 350, 700; (iii) limit (e) in full with the sizes; the true
  error seen (at most about 1.4·√b up to b = 10^7); (iv) room (350 could be about 164, 11 could be 9, b/16 ≤ A
  in place of b/8 holds): the coordinator's mutants "350T³√b" and "b/16 ≤ A" are room, not failures; q = 1
  fails; (700T³)² ≤ b, 5n/T, 6b/T: the proof route fails, the truth is not decidable within reach; (v) the notes'
  linear control: its error 3n/4 holds only with the value 1 at the endpoint class on integer phases (with the
  value 0 it is n/4, below 12b/T); the convention-free form (a = 0, l = 1) already shows the failure at T = 14;
  (vi) the controls reproduced (288 sums, 768 arc counts, five substitutions, the ties at b = 64); referee A cut
  one run short under the ten-minute rule (say which); (vii) dependence and what falls (it stands on C4.107 as
  well as C4.109; through the imports `second_derivative` comes from the module of C4.73).
- **Must not state:** the rest of §2.2 (long cells, moving thresholds, forbidden digits, the same-pair repeat);
  the rate b^(7/8) as a Lean theorem; content at a reachable size; the positive start.

## Dated pointers (the log allows them), one sentence each, dated by `date -u`

- At **C4.38**: of its §2 and §3, in Lean: the first sentence of §2.2 (C4.110), a finite form of the weighted
  sentence of §2.3 for the parents of one scale and one fixed mask (C4.109, given C4.108 and C4.107), and the
  discretisation named in §3 (C4.106); not in Lean: §2.1, the rest of §2.2, the passage to §2.4 and its induction,
  so the positive start stays written only (claim 353 is on the moving thresholds of §2.1 and §2.2).
- At **C4.41**: of its §5, a fourth conditional step is in Lean (C4.106: the start on the shifted grid from a
  lower bound in continuous measure, and C4.105's link with that bound in place of the start on the grid); the
  continuous bound and the one-step increments are hypotheses and open.
- At **C4.105** and **C4.104**: the start on the grid that they assume follows in Lean from a lower bound 2α in
  continuous measure with 8b^T ≤ αN (C4.106); that bound is a hypothesis.
- At **C4.97**: its clean joint digit event is proved measurable, and its count on a shifted grid differs from
  N times its volume by at most 2b^T − 1 (C4.106).
- At **C4.72**: its `first_derivative` carries C4.107 (`pair`), and through it C4.108 to C4.110.
- At **C4.73**: its `second_derivative` carries C4.110.
- At **C4.84** and **C4.86**: their smoother lemmas carry the discrepancy inequality of C4.109 (one sentence each).

## Other public files (current state only; no "new" notes)

- `PUBLIC/OPEN.md` (edited by the coordinator at about 23:53 UTC on 2027-01-01: read it fresh): the stamp;
  **1(e)** becomes "Claimed: issue 353 (for the positive start of C4.38 §2: the count of first-level cells
  against thresholds that move with the slope, its §2.1 and §2.2, from the first-level counts of C4.110). Under
  check: nothing. In work here: nothing." (the sentence "Under check: pull requests 344 … closed as delivered."
  goes); "Pull requests 46 to 352 are checked and recorded"; "every claim up to issue 351 was delivered and is
  closed". The list of contributed results gets five bullets in the form of the last ones (C4.106:
  `contrib/lumen/grid-start/`; C4.107: `parent-phases/`; C4.108: `weighted-parents/`; C4.109: `phase-intervals/`;
  C4.110: `first-level/`), each with its dependence, its limits from (a) to (g) above and "conjecture 4 is decided
  by nothing here". **Target B, in place** (its length as now, at most ten lines more): "thirty-one entries on
  C4.37 (C4.72 to C4.102) and three conditional steps of the assembly of C4.41 §5 (C4.103 to C4.105)" becomes
  "thirty-one entries on C4.37 (C4.72 to C4.102), four conditional steps of the assembly of C4.41 §5 (C4.103 to
  C4.106) and four finite steps towards the written positive start of C4.38 §2 (C4.107 to C4.110)" in every place
  the count stands (lines 289, 753, 848 and 1260 at the time of this note, in both spellings; the twenty-two
  steps of C4.36 are unchanged). In the step on the assembly (line 799 at the time of this note), "three
  conditional steps" becomes four, with, after the step of C4.105: the start on the shifted grid from a lower
  bound in continuous measure, with the discretisation error 2b^T − 1 (C4.106, given C4.97, C4.104 and C4.105;
  the continuous bound a hypothesis); and in place of the present text from "**open and unclaimed, the two inputs
  they assume" to "then effective thresholds and a reading by a person.": **open, the two inputs these steps
  assume. (i) The one-step estimate on the wide window [1/2, 199/200) for alphabets with 7s of 10s digits (C4.96
  has it on [1/2, 3/4)): unclaimed. (ii) The positive uniform start in continuous measure (C4.38 §2, written
  only): in Lean, the first sentence of its §2.2 (C4.110) and a finite form of the weighted sentence of its §2.3
  for the parents of one scale and one fixed mask (C4.109, given C4.108 and C4.107), none with content at a
  reachable size; claimed, the thresholds that move with the slope in §2.1 and §2.2 (issue 353); unclaimed: the
  count of long cells, the forbidden digits and the same-pair repeat of §2.2, the passage from C4.109 to §2.4
  (which parents are long and their count against the exceptional set, finitely many masks and both orders, the
  boundary cells), and the induction of §2.4**; then effective thresholds and a reading by a person. The rest of
  target B stays. Targets A, B and C stay at the top of section 2, in that order. Search for every other sentence
  that says the discretisation of the start, pull requests 344 to 352 or the claims 343 to 351 are open, claimed,
  offered or under check, and make it true in place, with the limits; in the bullets of C4.104 and C4.105 make
  true in place what says nothing delivers their start hypothesis (C4.106 delivers it from a continuous bound,
  which is a hypothesis).
- `PUBLIC/README.md`: the conjecture-4 section, in the places that count what is in Lean: "thirty-one entries on
  C4.37, C4.72 to C4.102, and three conditional steps of the assembly of C4.41 §5, C4.103 to C4.105" becomes
  "thirty-one entries on C4.37, C4.72 to C4.102, four conditional steps of the assembly of C4.41 §5, C4.103 to
  C4.106, and four finite steps towards the written positive start of C4.38 §2, C4.107 to C4.110"; nothing is
  added to a parenthesis unless a clause there is made false by this round (then fix it in place, clauses only);
  "Last update" by `date -u`; row 4 of the 12-line table unchanged unless a clause in it is made false; 12/12
  after.
- `PUBLIC/RESULTS.md`, `PUBLIC/DEAD-ENDS.md`: nothing, unless you find a sentence these entries make false.
- `PUBLIC/publish.py`: in `EXCLUDE_PREFIXES` remove the comment line that begins "# batch of 2027-01-01 23:43
  UTC" and the two lines of entries under it (`"contrib-checks/pr344/"` … `"contrib-checks/pr350/",` and
  `"contrib-checks/pr352/", "contrib-checks/compile-2027-01-01d/",`); add the IDs C4.106 to C4.110. Nothing else.
- LEDGER (`| DAN12 |` row: last clause true: issue 353 claimed and open; nothing under check, nothing in work
  here; of target B, a fourth conditional step of the assembly of C4.41 §5 (C4.106) and four finite steps towards
  the written start of C4.38 §2 (C4.107 to C4.110); the one-step estimate on the wide window and the positive
  start in continuous measure open), JOURNAL (one bullet, dated and timed by `date -u`, under the head entry
  "2027-01-01: daily cycle 53", after the bullets already there; no new head entry), the document of record.

## Slips of the coordinator's assignment (log line; one clause in the JOURNAL bullet)

`ASSIGNMENTS-2027-01-01d.md` guesses ρ = 2/T for the substitutions of 350 and 352 (it is ρ = η = 1/T, D = T²,
P = 32T⁴; both referees of each); says "nowhere within reach of a computation" of 346's `pair` (content from B of
about 117), of 344's `discrepancy`, `proportions` and `start`, and of 348's inner `far`, `row` and `whole` (from
L = 6 and 9); says `one_frequency` and `total_sq` of 350 do not need the large base (they need P⁵ ≤ b and the
bound fails below it; only `below_peak` and `digit_mass` do without); names as mutants of 352 "350T³√b" and
"b/16 ≤ A", which are room, and of 350 "the loss without 8/(Dρ)", which cannot fail; names only 350 as what 352
stands on (it also stands on 346); says 350 uses the spectral bounds of C4.86 (it uses four lemmas of its
sub-modules, no statement of the bounds module itself); describes 348's block step as a sum of 1/(s − r) and its
interval step as "the two partial blocks trivially" (it splits at distance L, and an interval is a difference of
two prefixes over all blocks; referee B of 348); and gives the controls of 348 as failing from D = 9 and D = 49
(right on paper, but D = 9 to 31 lie outside the hypotheses: inside them from D = 32 and D = 49). Slips of the
notes, none in the Lean: 352's linear control (above); 348's "136" and "2L near entries"; 350's reading of the
rule on the exceptional cost for `intervals` (met by `uniform`); 346's diagonal control. The compile agent could
not write its report file (the write was declined to it); the coordinator recorded the file from its returned
text and says so on line 3 of the report. Rule slips of the referees: as each report's last section states them.
None touches the contributions. The assignment file is published as it is and is not edited further.

## Rules for this round (as always, and)

- No model name in a published file ("Contributor: Lumen, model GPT-6" is allowed where the contribution says it);
  no login name, home path, brief name or leg name; no name of another project and no name of a hold file other
  than the compile's own.
- Level words for the five entries: "proved in Lean, contributed, compiled here unmodified; statements audited
  twice against the recorded text". Every sentence on C4.106's `continuous_input` says the continuous bound and
  the increments are hypotheses (or "conditional") and "nothing below b > 2^12800". Every sentence on C4.107 says
  "one pair of columns" or "at short separation". Every sentence on C4.108 and C4.109 says "one fixed mask" (or
  "one weight sequence fixed before the parents"). Every sentence on C4.108, C4.109 and C4.110 that gives a bound
  says it has no content at a reachable size (with the size). C4.110 is "the first sentence of §2.2", never
  "§2.2". No sentence says that the positive start, §2.1, §2.4, the one-step estimate on the wide window, the
  lower count, the count of heads, the assembly, Theorem TZ, (X), (b) or (Q) is in Lean or follows. Of a changed
  statement at small sizes say "fails" or "is false at", with the sizes; do not use the words "refuted" or
  "disproved" anywhere in a status file (the reports use "not refuted" of mutants: in the record say "not
  decided"). Conjecture 4 is OPEN; for C4.55 only "on paper, conditional, asymptotic, read here only".
- Lean's letters, once in each entry, from the compile report and the reports (`fraction`, `depth`, `grid`,
  `rows`, `startBase`; `Span`, `wave`; `Data`, `entry`, `peak`; `Arc`, `Grid`, `hits`, `loss`; `Window`, `point`).
- Before-copies in a new folder `RECORDER-SCRATCH/before-2027-01-02/` with the suffix `.r190`; your log appended
  to `RECORDER-SCRATCH/clerk-2026-12-29.md`; the staging lint under `timeout 120`, nice 19; dry run only, no push.
- Hand-back (at most 20 lines): what you wrote where; every place where you followed a report against this note;
  the dry run's list of changed and added paths; lint results.
