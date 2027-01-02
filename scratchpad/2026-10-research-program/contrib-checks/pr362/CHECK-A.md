# Pull request 362 (`contrib/lumen/first-volume/`, claim 361), referee A

Written 2027-01-02 from 06:01 UTC (date -u). Lean not compiled by me: the six modules and the imported
statements were read as text. The compile report (`contrib-checks/compile-2027-01-02/REPORT.md`) did not exist
when these verdicts were written (only two empty folders at 06:04 UTC); no comparison made.
Referee B's files not read. My files: `contrib-checks/pr362/A/` (FIRST.md, consts.py/.out, volume.py/.out,
volume_large.out, grid.py/.out); runs on the M4, all in the foreground, each under two seconds.

## Verdict

**PROVED AS STATED** (by reading; given the imported statements of 360, 358, 344, C4.103, C4.97 exactly as their
sources state them, and given a clean compile). All four end statements (`volume_lower`, `first_fraction`,
`grid_fraction`, `alphabet`) and the thirteen inner theorems follow line by line; every constant checks in exact
rationals. No error, no gap found. Nothing in 362 gives content at any size below b = 4.9·10^69.

**Statement that may be recorded.** For every natural b ≥ (700·10000^8)^2 = 49·10^68 and every finite set Z of
naturals with #({0,…,b−1} \ Z) ≤ 3b/10, the set E = C4.106's `clean b 1 Z` = {t ∈ [1/2, 199/200) : the first
base-b letters ⌊bt²⌋, ⌊bt³⌋ (C4.97's `event` at depth 1, floors, integer parts subtracted) are distinct and in Z}
has vol(E) ≥ 3/800 and vol(E)/(99/200) ≥ 1/132; for every real ξ and real N ≥ 3200b, among the integers j with
1/2 ≤ (j+ξ)/N < 199/200 at least the proportion 1/200 have (j+ξ)/N ∈ E; the same two fraction bounds for
Z ⊆ {0,…,b−1} with 10#Z ≥ 7b. Depth one only; given the (unrecorded) statements of 354 to 360.

## Lean files: scan and what they state

Scan of the six files for every word of the brief's rule 5 (`#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`,
`implemented_by`, `extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`):
no hit. 286 lines (43+57+39+58+49+40), 17 theorems (3+2+2+3+4+3, counted: agrees with the table and the notes),
definitions `root`, `Point` (structure), `interval`, `omitted`. Imports: `FCClean` (360) and `GDStart` (344).
`reproduce.sh` (read, not run): `mktemp -d`, an optional `lake exe cache get`, a `git fetch` of pull-request heads
and `git archive` if folders are absent, and it regenerates `Pinned.lean` from `full-heads/extract.sh` plus a
path outside the contribution (seven lines of a vendored statement file): the pattern the
assignments file already names; nothing else beyond compiling and printing. `check.py`: pure computation.

The end statements as I read them (namespace `Lumen.FirstVolume`; `threshold` is `Lumen.FirstMass.threshold :
ℝ := (700*((10000:ℝ)^2)^4)^2`, the only `threshold` in the namespaces opened in FVMass/FVGrid):
- `volume_lower {b : ℕ} {Z : Finset ℕ} (hb : threshold ≤ (b:ℝ)) (hz : (#(omitted b Z):ℝ) ≤ 3/10*b) :
  3/800 ≤ volume.real (Lumen.GridStart.clean b 1 Z)`, with `omitted b Z = range b \ Z`.
- `first_fraction` (same hypotheses): `1/132 ≤ Lumen.GridStart.fraction b 1 Z` (= volume.real / (99/200)).
- `grid_fraction {N : ℝ}` (same hb, hz) `(hn : 3200*(b:ℝ) ≤ N) (ξ : ℝ)`:
  `1/200 ≤ (#(Lumen.GridRows.good b 1 Z N ξ):ℝ) / #(Lumen.GridRows.wide N ξ)`.
- `alphabet (hb) (hz : Z ⊆ range b) (hc : 7*b ≤ 10*#Z)` (naturals): the conjunction of the last two for all N, ξ.
Inner: `from_square` (0 < B, B/4 ≤ x ≤ B(199/200)² ⇒ `Point B x (height (3/2) B x)`: 1/2 ≤ √(x/B) ≤ 199/200,
B·root² = x, B·root³ = y); `inverse` (0 < B, 0 ≤ y ⇒ height(3/2)(height(2/3) y) = y); `from_cube`; `points`
(10000 ≤ B, e ∈ pool B ⇒ both span ends are Points); `trace_pair` (t ∈ [root lo, root hi) ⇒ t ∈ I,
Bt² ∈ [sq.lo, sq.hi), Bt³ ∈ [cb.lo, cb.hi)); `length_bound` (1/(4B) < root hi − root lo); `disjoint`;
`at_zero` (0 ≤ x < 1 ⇒ `letter b 0 x` = (⌊bx⌋₊ : ℤ)); `event_one`; `inside` (interval b e ⊆ clean b 1 Z for
e ∈ FirstClean.clean b (omitted b Z)); `interval_mass`; `mass_sum` (#clean·1/(4b) ≤ vol); `omissions`.

## Imported statements relied on (taken as given), with the hypotheses 362 discharges

360 (`Lumen.FirstClean`): `clean_count` (FCClean; threshold ≤ b, (#D:ℝ) ≤ 3b/10 ⇒ 15b/1000 ≤ #clean b D;
discharged with b := ↑b, D := omitted b Z); `large` (FCClean; threshold ≤ b ⇒ 10000 ≤ b); `allowed` (FCClean;
10000 ≤ b, e ∈ clean b D, x ∈ [sq.lo, sq.hi), y ∈ [cb.lo, cb.hi) ⇒ ⌊y⌋₊ < ⌊x⌋₊, ⌊x⌋₊ < b, both ∉ D; met by
`trace_pair`); `good` (FCPair; Fits of both spans, sq.hi ≤ b, cb.lo + 1 ≤ sq.lo); `separate` (FCLabels; e ≠ f in
the pool ⇒ distinct square and cube digits); `constant_digit` (FCSpan); `bounds` (FCBand, with the Band facts);
definitions `pool`, `clean`, `sq`, `cb`, `block`, `other`, `rise`, `Span`, `Fits`, `digit`, `squareDigit`.
358 (`Lumen.FirstMass`): `squares`, `cubes`, `square_cube`, `cube_square`, `threshold`; 356: `height`.
344 (`Lumen.GridStart`, C4.106): `band`, `clean`, `in_band`, `finite_volume`, `fraction`, `proportions`
(0 < b, 5 ≤ N ⇒ |#good/#wide − fraction b T Z| ≤ 8b^T/N; discharged: b ≥ 10000 > 0, N ≥ 3200b ≥ 5).
C4.103 (`Lumen.GridRows`): `good`, `wide`; C4.97 (`Lumen.UniformTransfer`): `event`, `written`;
`Lumen.Endpoint.letter`; `Lumen.NearVertex.sample` = (j+ξ)/N.
**Difference from the assignments file:** it names `unique_labels` among the used statements; the sources use
`separate` (from which `unique_labels` is proved) and not `unique_labels`; they also use `allowed`, `good`,
`bounds`, `constant_digit`, `large`, which the file does not name. 344's `start` and `continuous_input` are not
used at all. No imported statement was found false or empty as stated (all are used with hypotheses met).

## Q1. Proved as stated?

Yes, for each of the 17 theorems, following the Lean text and the notes' steps 1 to 4:
- Pullback: on the square-fast piece (inl, q = 3/2) sq = `block` and cb = `rise` of it, so Point at lo and hi is
  `from_square` with B/4 ≤ lo (Bounds.low) and hi ≤ 4B/9 ≤ B(199/200)² (Bounds.high, linear in B > 0). On the
  cube-fast piece (inr, q = 2/3) sq = `other` = height(2/3) of the cube span and cb = the cube span; `from_cube`
  needs 0 ≤ y: lo from Fits.nonneg, hi from lo + 1/2 < hi; B/4 ≤ B(4/9) ≤ sq.lo by `cube_square` on low'; sq.hi ≤
  B(199/200)² by high'. `inverse` is the exact rpow identity on nonnegative input ((2/3)(3/2) = 1).
- `trace_pair`: 0 ≤ root lo ≤ t < root hi and strict monotonicity of x ↦ x², x³ on [0, ∞): the left end is
  included (weak), the right end excluded (strict); t < root hi ≤ 199/200.
- `length_bound`: B(R−L)(R+L) = sq.hi − sq.lo > 1/2 (Fits.wide) and R+L ≤ 2·199/200 ≤ 2 ⇒ R − L > 1/(4B).
- `disjoint`: a common t gives ⌊Bt²⌋₊ = squareDigit e = squareDigit f, contradicting `separate`.
- `inside`: `allowed` gives distinct floors, ⌊x⌋₊ < b and both ∉ range b \ Z; hence both ∈ Z; `event_one` with
  `at_zero` (t², t³ ∈ [0,1) on I) gives C4.97's `event b 1 Z t`.
- `mass_sum`: measure of the finite disjoint union of the measurable Ico's, each ≥ 1/(4b), inside
  clean b 1 Z ⊆ band (finite volume: `measureReal_mono` needs no measurability of the superset).
- Arithmetic of the ends: see Q4. `omissions`: #(range b \ Z) = b − #Z for Z ⊆ range b; 10(b − #Z) ≤ 3b.

## Q2. Is the object the record's object?

Yes, by definition, not by a lemma: the end statements are about `Lumen.GridStart.clean b 1 Z` itself, i.e.
C4.97's `event` at depth 1 on C4.106's band [1/2, 199/200). `written b 1 t j` = `letter b 0 (t² if j = 0, t³ if
j = 1)` (0/2 = 1/2 = 0, parity decides), `letter b 0 x` = ⌊bx⌋ − b⌊x⌋ with integer floors; on I, ⌊t²⌋ = ⌊t³⌋ = 0
and ⌊bx⌋ = ⌊bx⌋₊ (bx ≥ 0): no leading-zero convention hidden. Injectivity on Fin 2 = distinctness; membership is
∃ a ∈ Z with (a:ℤ) = written, equivalent to the natural floor lying in Z. Normalisation: vol(I) = 99/200, so
`fraction` is the probability under uniform t on I of C4.38 §2. Grid: `wide N ξ` = Ico ⌈N/2 − ξ⌉ ⌈199N/200 − ξ⌉
= {j : 1/2 ≤ (j+ξ)/N < 199/200} (C4.103's `mem_wide`, N > 0), `good` = those with the event. The notes' d(x)
and E match word for word. The alphabet: Z any finite set of naturals; only its trace on range b matters.

## Q3. Hypotheses; can they hold together; does the record meet them

threshold ≤ (b:ℝ) (b natural), (#(range b \ Z):ℝ) ≤ 3/10·b, 3200b ≤ N (real), ξ real; for `alphabet`
Z ⊆ range b and 7b ≤ 10#Z. Jointly satisfiable (b = 5·10^69, Z = range b, N = 3200b, ξ = 0). The record's choice:
C4.38 §2 first paragraph, "for sufficiently large integer b, any alphabet omitting at most 3b/10 letters": the
first hypothesis makes "sufficiently large" explicit (b ≥ 4.9·10^69), the second is the record's omission
condition verbatim. N ≥ 3200b: C4.41's N = b^s/((b−1)p^(2s)) is far larger at the record's sizes (not an
input of C4.38 §2; stated only for the grid form).

## Q4. Constants re-derived (exact rationals, `A/consts.out`)

threshold = (700·10^32)² = 49·10^68 exactly; ≥ 10000. 15/1000·1/4 = 3/800. (3/800)/(99/200) = 1/132 exactly.
8b/N ≤ 1/400 ⇔ N ≥ 3200b. 1/132 − 1/400 − 1/200 = 1/13200 > 0 (the margin; the best grid constant this chain
gives is 67/13200 ≈ 1/197.015). Length lemma decided exactly (squaring twice) on 60 boundary cases at B = 10000,
10007, 49·10^68, including X1 − X0 = 1/2 exactly and X1 = B(199/200)²: all pass; the sharp constant of the
route is 50/199 per B, i.e. 1/(3.98B). `omissions` checked for all b ≤ 200 and all sizes.

## Q5. Rules of the claim (as the assignments file quotes them; the issue text itself not read by me)

- Inversion at an endpoint: **met**. Both endpoints of both spans on both pieces are exact Points; the cube-fast
  inversion uses rpow only at nonnegative input (`inverse`, hypothesis 0 ≤ y discharged from Fits).
- Intervals not disjoint: **met** (`disjoint`, through 360's `separate`, across the split as well).
- The length 1/(6b): **met, stronger**: every interval has length > 1/(4b) (`length_bound`).
- A floor or alphabet mismatch: **met** (Q2); `alphabet` requires Z ⊆ range b (necessary: see Point 5).
- The normalised bound below 1/200: **met**: 1/132 − 1/400 ≥ 1/200 with margin 1/13200.

## Q6. The controls of `check.py` (read, not run), reproduced by `A/grid.py`

Own exact-integer recount over b ∈ {8, 10, 12, 20, 27, 32, 64}, the three grids, the four alphabets:
**822,124 grid points, 15 with a digit tie (bt² or bt³ an integer), 84 combinations**: all three as the notes
report. Every proportion ≥ 1/200 (smallest 3197/12675 ≈ 0.2522, b = 8, N = 25605, ξ = −5/2). Besides, each grid
proportion was compared with the exact volume fraction of the same alphabet (`A/volume.py`): deviation at most
0.0371 of C4.106's bound 8b/N, consistent with the identification of the grid event and E. The two negative
controls (letter at t = 1 is 0 while ⌊10·1⌋ = 10; the seven letters {10,…,16} at b = 10 meet 10#Z ≥ 7b but lie
outside range b) and the exact constants are reproduced in `A/consts.out`.

## Q7. Differences from the recorded text (C4.38 §2)

- Depth T = 1 only: **narrower** (the record: every fixed T).
- "a positive constant depending only on T": **explicit constant** 1/132 (volume 3/800), from b ≥ 4.9·10^69
  (**explicit constant** for "sufficiently large").
- "a long cell has diameter at least b^(−j)/6": at j = 1, in t, **explicit constant, better**: > 1/(4b), through
  the square span (> 1/2) and (t²)′ ≤ 2 instead of the fast span and F′ ≤ 3.
- The cells are 356's `Long` units with 360's spans and labels (taken as given), not re-derived here.
- The grid form (`grid_fraction`) is not in C4.38 §2: it is C4.106's discretisation at T = 1: **wider** use.

## Q8. What the record may state, what it must not

May: the recordable statement above, given 354 to 360 as stated and C4.106. Must not: any start at depth T > 1,
any induction through parents (§2.3, §2.4), anything at b below 4.9·10^69, that it discharges the continuous
hypothesis of C4.106's `start` or `continuous_input` at the depth C4.105 needs (see Point 7), or anything about
conjecture 4, which is OPEN.

## Q9. Anything that should stop the recording

Nothing in 362 itself. Its end statements rest on 360's `clean_count` (and through it 354 to 358), which are
refereed at the same time and not recorded: 362 can be recorded only with (or after) them; the compile is pending.

## Point 1. Derive first

From the notes' account with my own constants: each clean tag gives an interval of length
≥ (1/2)/(b·2·199/200) = 50/(199b); vol(E) ≥ (15/1000)·50/199 = 3/796; fraction ≥ 50/6567 ≈ 1/131.3; grid
≥ 50/6567 − 1/400 = 13433/2626800 ≈ 0.005114 ≥ 1/200. Same threshold. The contribution's constants are weaker
by the factor 199/200 only (R + L ≤ 2 instead of ≤ 199/100); no other difference.

## Point 2. End statements in ordinary mathematics from the Lean text

Written out in "Lean files" above. Casts: b natural, cast to ℝ in threshold, omission and N conditions;
`omitted` is a natural count cast to ℝ (3/10·b not rounded); `7*b ≤ 10*#Z` in ℕ; the window is a Finset ℤ with
ceilings at both ends (left end included, right end excluded: exactly the half-open I); the ratio is real
division (#wide > 0 by C4.106's internals, N ≥ 5). vol is `volume.real` (finite: E ⊆ I). No natural subtraction
in the end statements (only inside `omissions`, guarded by Z ⊆ range b). Beside the notes: identical.

## Point 3. Constants and thresholds

All constants in Q4. The statements hold from b ≥ 4.9·10^69 and, where they hold, say more than the trivial bound
(0) at every such b. **No content at any size within reach.** Inner statements tested at reachable sizes: the
length lemma (exact), the letter convention, and the inequality vol(E) ≥ 3/800 itself at b = 8 to 2000 (Point 4).

## Point 4. Tests with my own code

- Both pieces (q = 3/2 on t < 2/3, q = 2/3 on t ≥ 2/3) are covered by the volume and grid tests over all of I;
  breakpoint ties t² and t³ crossing grid lines at the same t occur at t = 2/3 (b = 27: 12/27 and 8/27) and
  t = 3/4 (b = 64) and are ordered exactly (key t⁶ rational). Left end 1/2 included, 199/200 excluded.
- vol(E) at small b (`A/volume.out`, `volume_large.out`; lengths at 60 digits, error below 10^(−50)): with no
  omission, fraction 0.846 (b = 8) to 1.000000 (b ≥ 1000); with the contributor's omitted runs, min fraction
  ≈ 0.25 to 0.355; with a greedy worst omission of ⌊3b/10⌋ letters, fraction 0.15 to 0.23 at every b tested
  (8, 10, 12, 20, 27, 32, 64, 100, 200, 1000, 2000): the inner inequality holds there with large room (greedy
  is not the exact minimum; outside the statement's range; no evidence either way for the range).
- Length lemma at the closed-end and exact-1/2 boundary cases: passes.

## Point 5. Changes that must fail (`A/consts.out`)

1. Length constant 1/(4B) → 1/(3.97B): **fails exactly** at B = 10000, X1 = B(199/200)², X1 − X0 = 1/2 + 10^(−12).
   (1/(3.99B): holds with room.)
2. Closed right end of the interval: span [16/5, 4] satisfies Fits (hi ≤ digit + 1 = 4); at t with Bt² = 4 the
   floor is 4 ≠ 3: **fails exactly** (`constant_digit`/`trace_pair` break).
3. Omission hypothesis dropped: Z = ∅ gives vol(E) = 0 < 3/800: **fails exactly**.
4. `alphabet` without Z ⊆ range b: Z = {b, …, b+6} at b = 10 meets 10#Z ≥ 7b, E = ∅: **fails exactly**.
5. N ≥ 3000b in place of 3200b: 1/132 − 8/3000 < 1/200: the proof no longer closes; **not decided**.
6. 1/197 in place of 1/200: the chain gives 67/13200 < 1/197: **not decided**.

## Point 6. `check.py`

See Q6: every count the notes report (822,124; 15; 84) reproduced; all 84 proportions ≥ 1/200.

## Point 7. Against C4.38 §2, sentence by sentence

Formalised: the first sentence of §2 ("for every fixed T … probability bounded below by a positive constant …
jointly distinct in that alphabet. Use floors at boundaries") at T = 1, with constant 1/132 from b ≥ 4.9·10^69;
from §2.1, at level j = 1, "a long cell has diameter at least b^(−j)/6" (here > 1/(4b)) and the use of "two long
cells cannot use the same whole grid index of either power, even across the split" (through 360) to make the
intervals disjoint. The objects (d(a), p(a), slope ranges, the fast/slow orders on the two pieces, the split at
2/3) enter only through 356 to 360 and are not touched here; the alphabet is the record's. **Not delivered** (the
notes say so, and I find the same): no start at any T > 1; nothing of §2.2 beyond what C4.110 holds; nothing of
§2.3 (average over parents, forbidden mask) or §2.4 (induction); no other open input of C4.41 §5. C4.106's
`start` at T = 1 would accept α = 1/264 with N ≥ 2112b, but its `continuous_input` needs the continuous bound at
depth δ = ⌈100/rate δ⌉ with rate < 1/800, i.e. depth > 80,000: not discharged by 362.

## Point 8. Rules of the claim

All five met (Q5); the length rule met with a stronger constant.

## Point 9. What the record may state, and its limits (ten lines at most)

1. In Lean (given 354 to 360 as stated, C4.106, C4.103, C4.97): for natural b ≥ 4.9·10^69 and Z omitting at most
2. 3b/10 of {0,…,b−1}, the depth-one clean event E of C4.97/C4.106 on [1/2, 199/200) has vol(E) ≥ 3/800 and
3. normalised measure ≥ 1/132; on every shifted grid (j+ξ)/N with N ≥ 3200b at least 1/200 of the window's points
4. are in E; the same for Z ⊆ {0,…,b−1} with 10#Z ≥ 7b. Limits: depth T = 1 only; no content below 4.9·10^69;
5. no induction, no start at T > 1, not the continuous input C4.106's `continuous_input` needs (depth > 80,000);
6. conditional on the unrecorded 354 to 360; nothing about conjecture 4, which is OPEN.

## What I could not check

The compile (not mine; report absent at writing). The proofs of the imported statements of 354 to 360, 344,
C4.103, C4.97 (taken as given). Whether Lean's `rw [cube_square …] at ll hh` elaborates as the text intends is
for the compile. The issue's own wording of the rules (quoted from the assignments file). vol(E) ≥ 3/800 cannot
be tested in the statement's range; the greedy worst alphabet at small b is not a proven minimum.

## Rule breaches of my own

One empty `python3 -` call on the shared reading machine (an empty here-document, no computation, exited at once) was made without the
prior load read, `timeout` and `nice`. Nothing else; nothing of mine is left running on the shared machine or the M4.
