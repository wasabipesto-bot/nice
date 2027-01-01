# Clerk note 189 (2027-01-01, after round 188): pull requests 335, 336, 338, 340 and 342 checked (entries C4.102 to C4.105; 335 has no entry of its own): the corner mean of C4.94 is identified in Lean with the normalised area integral over the parent square for flat tests, so display (5) holds there with the area average; three conditional steps of the assembly of C4.41 §5 are in Lean (from a lower count of good grid points to the prefix count and the rectangle; from a positive start and one-step increments on the wide window to that lower count, with the ordinary transfer of C4.97 widened to alphabets with room; the choice of sizes); the two analytic inputs of those steps are hypotheses and are open; a build recipe puts C4.95, C4.97, C4.100 and C4.101 into one Lean environment; no content at any reachable size

From the research coordinator. One recorder round, dry run only, as always. Take every date and time from
`date -u` in the same call (the date is 2027-01-01). Sources (read them whole before writing):
`contrib-checks/pr335/CHECK-A.md` (225 lines), `CHECK-B.md` (208); `contrib-checks/pr336/CHECK-A.md` (206),
`CHECK-B.md` (222); `contrib-checks/pr338/CHECK-A.md` (250), `CHECK-B.md` (218); `contrib-checks/pr340/CHECK-A.md`
(211), `CHECK-B.md` (206); `contrib-checks/pr342/CHECK-A.md` (218), `CHECK-B.md` (218);
`contrib-checks/compile-2027-01-01c/REPORT.md` (249 lines; recorded by the coordinator from the compile agent's
returned text, with a note on its line 3); `contrib-checks/ASSIGNMENTS-2027-01-01c.md` (with the paragraph the
coordinator added at its end after the compile agent's question); the contributions `contrib/lumen/joint-imports/`,
`parent-integral/`, `grid-rows/`, `wide-count/` and `grid-size/` in the public working copy (read only); the
entries C4.36, C4.37, C4.41, C4.76, C4.83, C4.85, C4.88 and C4.94 to C4.101; C4.41's text §5 whole
(`contrib/lumen/cube-lifts/` as its entry names it). The findings are posted on the five pull requests
(2027-01-01). Where this note and a report differ, follow the report and say so in your hand-back. Rounds 185 to
188 are published; the public repository is at `542265c9`; `PUBLIC/OPEN.md` and `PUBLIC/publish.py` were edited by
the coordinator at about 17:55 UTC on 2027-01-01 (1(e), the end of target B's step (3), the exclusion lines of this
batch): read them fresh. `JOURNAL.md` has the head entry "2027-01-01: daily cycle 53" with bullets already there.

**The entry numbers.** 336 is C4.102, 338 is C4.103, 340 is C4.104, 342 is C4.105. Pull request 335 gets NO entry:
it proves nothing (its notes say so, both referees agree); it gets one dated pointer at each of C4.95, C4.97,
C4.100 and C4.101, one clause in OPEN where the module-name collision is stated, and a log line. (A report that
writes another label is guessing; these are the numbers. Where the reports of 340 and 342 say "338" or "340", the
record says C4.103 and C4.104.)

**What is new in kind.**
(1) **C4.102 (336), the corner mean is the area average, for flat tests.** For naturals P, b ≥ 1, every node u of
the P-grid and every complex φ that is constant on the half-open cells of side 1/(Pb) in the unit square (C4.85's
`Flat (P·b)`; no bound, measurability or continuity assumed): φ is integrable on the half-open parent, the parent
has area 1/P², and the normalised Lebesgue integral over it equals the equal-weight mean over the b² child corners
(`identification`; `average` is C4.88's definition, the one C4.94 uses). An exact identity, no error term, no
limit. With it display (5) in the form of C4.94 holds with the area average over the floor parent of side
b^(1−m) (`five`: C4.94's `paired` with the mean replaced; the same twelve hypotheses in the same order, the same
constant C₀). This delivers claim 333 and closes, for flat tests, what the entry of C4.94 left on paper.
(2) **C4.103 (338), from good grid points to rows (C4.41 §5), conditional on the count.** For naturals p, Q, s,
L with b = pQ = 10s, s > 0: if for every Z ⊆ {0, …, b−1} with #Z ≥ 7s and every real ξ ∈ [0, 1) at least L
integers j have t = (j+ξ)/N in [1/2, 199/200) with the first s digits of t² and of t³ pairwise distinct and in Z
(`lowerCount b s L N`, N = `density b p s` = b^s/((b−1)p^(2s))), then C4.41's `prefixCount p Q b s L S` holds for
every finite S (`input_two`); with p coprime to Q, S nonempty of admissible indices and L > 0 the conclusion of
C4.41's `from_counts` follows word for word (`rectangle`). This delivers claim 337.
(3) **C4.104 (340), from a start and one-step increments to that count; the ordinary transfer widened.**
`original`: C4.97's ordinary transfer on [1/2, 3/4), |A_d/p_d − A_T/p_T| ≤ 2C/b^25, for every Z ⊆ {0, …, b−1}
with `room b #Z d` (b + 4d ≤ 2#Z + 2) in place of 4#Z ≥ 3b, the other hypotheses of C4.97 unchanged. `wide_lower`,
conditional: for b = 10s, N ≥ 5, γ, M, δ > 0, ⌈100/γ⌉ ≤ T ≤ s, b ≥ max(⌈16^(4/γ)⌉, ⌈(4MC/δ)^(1/25)⌉): IF for every
Z with ≥ 7s digits and every ξ ∈ [0, 1) the share f_i = #good_i/#wide on [1/2, 199/200) has f_T/p_T ≥ δ and
|f_i − (p_i/p_(i−1))·f_(i−1)| ≤ M·4^i·cost_i for T < i ≤ s (`increments`: exactly the type of C4.96's `step` with a
free constant M), THEN `lowerCount b s ⌊δN/(8·4^s)⌋ N`. This delivers claim 339.
(4) **C4.105 (342), the choice of sizes of C4.41 §5 (3) and (8), and the link.** For δ, α > 0, ε = 1/8 − 1/(8+δ),
c = 1/4 − ε/2, γ = ε/100, T = ⌈100/γ⌉, b = pQ = 10s, Q ≥ p^(7+δ), s ≥ max(T, ⌈8/α⌉): the record's conditions on c
and γ hold, b^((1−c+6γ)s) ≤ b^((3/4+ε)s) ≤ N = b^s/((b−1)p^(2s)), N ≥ 5, L = ⌊αN/(8·4^s)⌋ ≥ max(1, αN/(16·4^s))
(`sizes`); and, conditional on the same two analytic hypotheses with start α and constant M, and b ≥
max(⌈16^(4/γ)⌉, ⌈(4MC/α)^(1/25)⌉): `prefixCount p Q b s L S` with this positive L for every finite S
(`prefix_rows`). This delivers claim 341.
(5) **335, a build recipe.** The statements of C4.95, C4.97, C4.100 and C4.101 stand in one Lean environment when
the `continuous-response` module `CRRecord` is staged under a new name (a byte copy) and the one import line of a
staged copy of `ISSpace.lean` is changed; sources unedited. Built here by our own commands: all nine statements
identical text for text to the recorded printouts, the reversed import order gives the same output, the negative
control fails where it must. This delivers claim 334.

**Limits that must stand beside every sentence on them:**
(a) **C4.102 is for flat tests and the finite smoother only**: nothing identifies that smoother with the record's
convolution. `five` has the range of C4.94 (from b ≥ 500,010, i ≥ 50,001; the bound there is about 10^(−281.95)
at the smallest point). Given C4.94 (`paired`) and C4.88 (`split_gap`, `average`, `address`), C4.85 (`Flat`). Not
§4, not (1) (the Lean chain to (1) never needed it), not the count of heads.
(b) **In C4.103 the lower count is a hypothesis**, exactly the shape C4.41 §5 (1) to (3) would deliver; it is not
shown to hold at any size; at L = 0 both sides are trivial. **It is false at every small size decided**: with
L ≥ 1 and p ≥ 2 the two referees between them decided every pair (b, p), b = 10s ≤ 100, p | b, except six, and it
fails at all 64 of those and at (110, 5) (by size, or by an exact certificate: a shift and 3s removed digits that
meet every point with distinct digits, rechecked in exact fractions, up to b = 100, p = 4, N = 918,682); not
decided: p = 2 at b = 60 to 100 (at b = 60 the worst case found leaves 63 good points), p = 3 at b = 90; at p = 1
(allowed by the hypotheses, not used by the record) it fails at b = 10 and 20, and at b = 30 the exact minimum
over all alphabets is 2 to 5 at each of 19 shifts (so L ≤ 2 there); at b = 40 at most 196 (a search, not exact).
Take each figure from the report that has it (A: 63 of 70 and its table; B: the certificates, (100, 4), (110, 5),
the exact minima). No obstruction in principle at the record's sizes, which are out of reach. **One referee (B)
adds, on paper and by count: no index is `admissible` for p ≤ 3** (y = Q^s·η is a multiple of Q, so the first
digits of its square and cube are two multiples of Q: equal, or two digits in one bin, which the cap allows only
when ⌊p/2⌋ ≥ 2; 0 admissible at nine small sizes with p ≤ 3; 17,796 of 4^10 at (p, Q) = (4, 25)); so
`rectangle`'s hypotheses can hold together only for p ≥ 4, and no instance of them is known. Say it as one
referee's finding about C4.41's recorded definition; it costs the record nothing (its p is a large prime). Given
C4.41 (`from_counts`, the definitions `prefixCount`, `row`, `admissible`) and three lemmas of C4.97 (`place`,
`read_eq`, `event_iff`; none of its end statements: neither [1/2, 3/4) nor 4#Z ≥ 3b enters) and C4.76's `sample`.
(c) **In C4.104, `original` is the ordinary half only** (the stable form on the wider range of alphabets is not
offered) and says something only above b ≥ ⌈16^(4/γ)⌉ > 2^8000; given C4.96 (`step`, stated for every alphabet)
and C4.97 (`prob_eq`, `next_mass`, `cost_eq`, `accumulate`, `ratio_bounds`, `rate`); `mass` replaces C4.83's
`normalizer_lower`. **In `wide_lower` the start and the increments are hypotheses**: nothing proves either, and
neither can be tested at a size where the theorem speaks. `wide_lower` carries no gap condition on γ, so its own
hypotheses do not literally force b > 2^8000 (referee A's exact instance at b = 10, s = T = 1, γ = 100, where the
increments are vacuous); in the record's regime (γ < 1/500) nothing below 2^8000. The conclusion is empty (L = 0)
unless δN ≥ 8·4^s; `wide_lower` does not fix N. Given the definitions of C4.103 (`wide`, `good`, `lowerCount`; no
theorem of C4.103) and C4.76's `window_card`.
(d) **C4.105's link is conditional on the same two hypotheses** and says nothing below b ≥ ⌈16^(400/ε)⌉, which is
above 2^12800 for every δ (2^115200 at δ = 1). It is not composed with `rectangle` or `from_counts` (that would
further need p coprime to Q, S nonempty, admissible indices). The ten size theorems hold from s ≥ T, above 80,000
for every δ (720,000 at δ = 1; 41,040,000 at δ = 1/64): statements about sizes, which feed no proved count. Given
C4.103 (`input_two`, `density`) and C4.104 (`wide_lower`, `rowsNeeded`, `threshold`).
(e) **335 proves nothing** and changes no recorded file; the recipe is safe because it stages an explicit list of
31 topics (172 modules, 173 with the check file) that holds only the `bin-signs` copies of `Offsets` and
`Transfer`, which exist in more than one topic (the list decides this, not a check); across the tree 36 module
names occur in more than one topic; nothing in the scripts pins the sources to the commit the notes name (both
referees compared: unchanged); `reproduce.sh` requires only that the reversed root compiles and downloads under
`GET_CACHE=1` (not run here). The collision itself stays in the tree.
(f) **No content at any reachable size** in C4.102 to C4.105 (the ranges above; the generic lemmas name no
parameter of the record).
(g) **NOT in any of them:** the one-step estimate on the wide window [1/2, 199/200) for alphabets with 7s of 10s
digits (C4.96 has it on [1/2, 3/4), in its own range); the positive uniform start, in continuous measure or on the
grid (claim 343 is on its discretisation); hence the lower count, the count of heads, the assembly as a whole
(C4.36 §8, C4.41), (b), (Q), Theorem TZ, (X); the record's convolution; the application of (1); an effective
threshold at a reachable size; a reading by a person. Conjecture 4 is OPEN and nothing here bears on it.

**Order of the entries in `EXPERIMENTS.md`** (newest first): C4.105, C4.104, C4.103, C4.102, then C4.101.

**After this round.** Claimed: issue 343 (acknowledged by the coordinator on 2027-01-01; open). Filed during this
batch and not yet looked at here: pull requests 344, 346, 348, 350 and 352 and the claims 345, 347, 349, 351 and
353 (their titles name the start on the translated grid of C4.41 §5 and C4.38 §2.1 to §2.3); nothing of them is
merged, checked or recorded, and nothing is said about their content. Under check: nothing. In work here: nothing.

## The four entries (each above the one before; the form of C4.97 to C4.101)

For each entry give, in the form of the last entries: **Source** (the pull request, its folder, NOTES.md, the Lean
modules by name, check.py and reproduce.sh read and not run; merged 2027-01-01; the claim issue, closed as
delivered); **Statement** (from the compile report's section on that pull request: the definitions and the end
statements in full as Lean prints them, the other theorems in ordinary mathematics; the counts 20/19/15/11
theorems and 3/7/5/7 definitions; axioms: subsets of the three standard ones for all 65, five on two of them as
the compile report lists); **What it stands beside** (both referees); **Level**; **Points for the record** (from
the reports; take each figure from the report that has it); **Must not state**; **Rule slips** (log line only: as
the last section of each report states them). What follows names, per entry, what must be there.

### C4.102 (pull request 336, `contrib/lumen/parent-integral/`, namespace `Lumen.ParentArea`; claim 333)

- **Heading**, in the form of C4.101's: Conjecture 4, the corner mean of C4.94 identified with the normalised
  Lebesgue integral over the parent square for flat tests, and display (5) of C4.37 with the area average, in
  Lean, given C4.94 and C4.88; for flat tests and the finite smoother, not the record's convolution; not (1).
- **Stands beside:** the parent average Π of C4.37 §3 (take the paragraph from the reports) and C4.94's `paired`
  hypothesis for hypothesis.
- **Points:** (i) what the integral is in Lean (set integral over the half-open tile, divided by the real volume)
  and that integrability is proved from flatness alone, so the convention for non-integrable functions cannot
  enter; (ii) the floor parent on internal boundaries, as in C4.94; (iii) the partition into b² children and its
  disjointness; (iv) the constant C₀ = 96 + 40π + 72π² + √(16π² + 1024π + 837) ∈ [997.174410, 997.174411] and that
  m > 0 comes from C4.88's `split_gap`; (v) room: `at_torus` also holds at m = 0; b > 0 is needed; (vi) mutants:
  the normalisation 1/P (no change at P = 1), a neighbouring parent, a test flat at a level that P·b does not
  divide into fail; closed tiles break disjointness though the value survives; (vii) the controls reproduced
  (1,036 parents, 21,546 corners); `check.py`'s wrong-parent control compares two neighbouring means (referee B
  reassigned 7 sample points on parent lines: 7 of 7 differ); (viii) dependence and what falls; (ix) range and
  size; (x) the notes' `five` paragraph ("assume additionally"; flatness not restated there).
- **Must not state:** the record's convolution; (1), §4, the count of heads from this entry; content at a
  reachable size.

### C4.103 (pull request 338, `contrib/lumen/grid-rows/`, namespace `Lumen.GridRows`; claim 337)

- **Heading:** Conjecture 4, the passage of C4.41 §5 from good grid points on [1/2, 199/200) to the prefix count
  and to the rectangle of `from_counts`, in Lean, given C4.41 and three lemmas of C4.97; conditional: the lower
  count is a hypothesis, not shown to hold at any size and false at every small size decided.
- **Stands beside:** C4.41 §5 (the grid t = (j+ξ)/N, the window, the residue, every h, the alphabet with 7s
  digits), step for step (referee B's `FIRST.md` against the modules; referee A's diff of `rectangle` against
  `from_counts`).
- **Points:** (i) `lowerCount` as Lean prints it (Z ⊆ `range b`, so not vacuous through the alphabet; every real
  ξ ∈ [0, 1) where only the p^s(b−1) lattice shifts are used: the record's "uniformly in the grid shift"); (ii)
  `origin`: the two congruences, coprimality proved from p | b; `lift_eq` exact; `lift_inj`; `nonneg`; (iii) full
  power lengths for 2^k ≤ b (b ≥ 8 for the cube) and the identification of the head block with the fractional
  letters; (iv) `alphabet`: 7s = b − 3s, #E ≤ 2s and #W ≤ s from list lengths, no disjointness of E and W needed;
  (v) limit (b) in full, with both referees' figures and B's remark on p ≤ 3; (vi) wider than the record:
  `input_two` for every finite S, `rows` for any residue; (vii) mutants: b = 9s, the step p^s, the residue
  dropped, b = 7 in `length_power` fail; the right endpoint included, the absolute value for `toNat`, 6s are room
  (8s would not be delivered); (viii) the controls reproduced (2,227 samples; 193 successes, 172 at a nonzero
  shift; the other counts), which run over all residues; (ix) dependence and what falls (referee B's point (i));
  (x) the compile: built in a folder of its own with C4.41's compiled closure of 2026-12-28 on the search path
  read only (the compile report's section "Where `Product` came from"); one of those modules is not in the
  working copy and is not quoted.
- **Must not state:** that the lower count holds anywhere, or follows; the one-step estimate on the wide window,
  the start, the count of heads, (b), (Q); that the hypotheses of `rectangle` are met at any size.

### C4.104 (pull request 340, `contrib/lumen/wide-count/`, namespace `Lumen.WideCount`; claim 339)

- **Heading:** Conjecture 4, the ordinary transfer of C4.97 for every alphabet with b + 4d ≤ 2#Z + 2 (above
  b > 2^8000; ordinary only), and the passage from a positive normalised start and one-step increments on
  [1/2, 199/200) to the lower count of C4.103 with L = ⌊δN/(8·4^s)⌋, in Lean, given C4.96, C4.97 and the
  definitions of C4.103; conditional: the start and the increments are hypotheses.
- **Stands beside:** C4.41 §5 (1), (2) and (8) (the o(1) of (2) becomes 2MC/b^25; c_δ = δ/8; (7s)_(2s)/b^(2s) ≥
  4^(−s) is `mass`), and C4.97's `bound` for `original`.
- **Points:** (i) `room`, `sufficient`, `shrink`, `reserve`, `mass` with the exact checks of each report; room is
  weaker than 4#Z ≥ 3b at every d ≤ b/10 and sharp for `mass`; wider than the notes say (#Z ≥ b/2 + 2d − 1; 70 %
  only at d = b/10); (ii) `increments` against C4.96's `step` (same factor, same cost, weight 4^i, free M;
  `original` at M = 1); a huge M cannot make it automatic; (iii) `transfer`: the geometric sum, the factor 2, the
  rate b^(−25); C = `Lumen.UniformTransfer.C` = C₀ of C4.96 and C4.97; (iv) the two roundings (`rounding`,
  `samples` for N ≥ 5, the 8 = 2·4 of `count`); (v) `threshold` with a real 25th root, tight; (vi) limit (c) in
  full, with referee A's instance and referee B's account of what the start asks; (vii) mutants: d = b/10 + 1,
  2b ≤ 3n in `sufficient`, N ≥ 4 in `samples`, the row count without the 8, exponent 1/26 fail; room with
  2#Z + 1 (would break the notes' remark on one digit fewer), 2^i in `increments`, exponent 1/24 are room; (viii)
  the controls reproduced (15,858 room cases; 1,200 grids with 5 left and 4 right exact endpoints); (ix)
  dependence and what falls (referee B's section); (x) the compile folder as at C4.103.
- **Must not state:** the stable form on the wider alphabets; the one-step estimate on the wide window or the
  start as proved; that `wide_lower` fixes N or gives L ≥ 1 by itself; a bound below b > 2^8000; the count of
  heads, (b), (Q).

### C4.105 (pull request 342, `contrib/lumen/grid-size/`, namespace `Lumen.GridSize`; claim 341)

- **Heading:** Conjecture 4, the choice of sizes of C4.41 §5 (3) and (8) with explicit constants, and the link
  from a positive start and one-step increments on the wide window to the prefix count of C4.41, in Lean, given
  C4.103 and C4.104; conditional on those two hypotheses; nothing below b > 2^12800.
- **Stands beside:** C4.41 §5 (3) and (8), with the record's ε, c, γ, T made explicit (1 − c + 6γ = 3/4 +
  (14/25)ε).
- **Points:** (i) the definitions `gap`, `cut`, `rate`, `depth`, `grid`, `minimum`, `rows` and that `grid` is
  C4.103's `density` and `rows` C4.104's `rowsNeeded` by unfolding (`GSLink` compiles); (ii) the loss of b − 1
  paid by εs ≥ 1 (the exact cases of the reports); `factor` an equivalence; (iii) wider than the record: any
  δ > 0, p = 1 allowed, no primality or coprimality; (iv) room: α ≥ 8·2^(−s) suffices for the floor; b ≥ 16 in
  `large`; "s ≥ 64" in the notes is true and weak; (v) the increments cannot be made true by a huge M; (vi) limit
  (d) in full with the sizes at δ = 1 and δ = 1/64; (vii) mutants: δ/64 for the gap, c = 1/4 − ε, γ = ε/50, T =
  ⌈50/γ⌉, the minimum without ⌈8/α⌉, δ = 0 fail; b for b − 1 is room; (viii) the controls reproduced; "1,326
  rational gap parameters" are 1,326 pairs with 831 distinct δ; `check.py` also tests i = T, T + 1 with b fixed
  (harmless); (ix) dependence and what falls; (x) the compile folder as at C4.103.
- **Must not state:** that the two hypotheses hold; the composition with `rectangle`; a count of heads; (b), (Q);
  content at a reachable size.

## Dated pointers (the log allows them), one sentence each, dated by `date -u`

- At **C4.94**: its corner mean is the normalised area integral over the parent square for flat tests, in Lean,
  and display (5) holds there with the area average (C4.102; claim 333 delivered).
- At **C4.88**: its `average` is identified with the area integral for flat tests (C4.102).
- At **C4.96**: its `step`, stated for every alphabet, carries the ordinary transfer for alphabets with room
  (C4.104 `original`); the hypothesis `increments` of C4.104 has its type with a free constant; the same estimate
  on the wide window [1/2, 199/200) is not in Lean.
- At **C4.97**: its ordinary bound holds for every alphabet with b + 4d ≤ 2#Z + 2 (C4.104; the stable form not);
  three of its lemmas carry C4.103; with C4.95, C4.100 and C4.101 its statements stand in one Lean environment
  under the build recipe of pull request 335 (`contrib/lumen/joint-imports/`; built here; the module name used
  twice stays in the tree).
- At **C4.95**, **C4.100** and **C4.101**: the same sentence on the build recipe (one each).
- At **C4.83**: under room, C4.104's `mass` gives the lower bound of the normaliser that `normalizer_lower` gives
  under 4#Z ≥ 3b.
- At **C4.41**: of its §5, three conditional steps are in Lean (C4.103: from the lower count to `prefixCount` and
  the conclusion of `from_counts`; C4.104: from a start and increments to the lower count; C4.105: the sizes and
  the link); the two analytic inputs are hypotheses and open; one referee's remark that no index is `admissible`
  for p ≤ 3 (nothing lost: its p is a large prime).
- At **C4.37**: display (5) holds in Lean with the area average for flat tests (C4.102); the ordinary form of (1)
  for alphabets with room (C4.104); not in Lean: the record's convolution, the application of (1).

## Other public files (current state only; no "new" notes)

- `PUBLIC/OPEN.md` (edited by the coordinator at about 17:55 UTC on 2027-01-01: read it fresh): the stamp;
  **1(e)** begins "Claimed: issue 343 (for target B's assembly: the digit event at a fixed depth, from continuous
  measure to the shifted grid of C4.41 §5 on the wide window, with an explicit error). Filed and not yet looked at
  here: pull requests 344, 346, 348, 350 and 352 and the claims 345, 347, 349, 351 and 353; nothing of them is
  merged, checked or recorded. Under check: nothing. In work here: nothing." (the sentence "Under check: pull
  requests 335, 336, 338, 340 and 342, … (offered in Lean: …)." goes); "Pull requests 46 to 342 are checked and
  recorded"; "every claim up to issue 341 was delivered and is closed". The list of contributed results gets four
  bullets in the form of the last ones (C4.102: `contrib/lumen/parent-integral/`; C4.103: `grid-rows/`; C4.104:
  `wide-count/`; C4.105: `grid-size/`), each with its dependence, its limits from (a) to (g) above and "conjecture
  4 is decided by nothing here". In the C4.94 bullet make true in place what says its identification with the
  area average is on paper (in Lean for flat tests, C4.102). In the C4.100 bullet (lines 670 to 677 at the time of
  this note) make true in place "so as the tree stands it and C4.101 cannot be imported into one Lean environment
  with C4.97 until one is renamed": the name is still used twice in the tree; under the contributed build recipe
  (pull request 335, `contrib/lumen/joint-imports/`, checked twice and built here: `contrib-checks/pr335/`) the
  statements of C4.95, C4.97, C4.100 and C4.101 stand in one environment, identical to the recorded printouts.
  **Target B, in place** (its length as now, at most eight lines more): "thirty entries on C4.37 (C4.72 to
  C4.101)" becomes "thirty-one entries on C4.37 (C4.72 to C4.102) and three conditional steps of the assembly of
  C4.41 §5 (C4.103 to C4.105)" in every place the count stands (lines 289, 715, 800 and 1212 at the time of this
  note, in both spellings of the parenthesis; the twenty-two steps of C4.36 are unchanged). In step (3), in place
  of the present text from "offered and under check: the identification of the corner mean of C4.94" to "then
  effective thresholds and a reading by a person.": the identification of the corner mean of C4.94 with the
  normalised area integral over the parent square for flat tests, so that display (5) holds with the area
  average (C4.102, given C4.94 and C4.88; the chain to (1) does not need it); (4) the assembly (C4.36 §8 and
  C4.41 are written, not Lean): in Lean three conditional steps of C4.41 §5: from a lower count of good grid
  points on [1/2, 199/200) to the prefix count and, through `from_counts`, the rectangle (C4.103, given C4.41; the
  lower count a hypothesis, false at every small size decided); from a positive normalised start at a fixed depth
  and one-step increments on that window to the lower count, with the ordinary transfer of C4.97 widened to every
  alphabet with b + 4d ≤ 2#Z + 2 (C4.104, given C4.96 and C4.97; the start and the increments hypotheses); the
  choice of sizes of §5 (3) and (8) and the link from those two hypotheses to the prefix count (C4.105, given
  C4.103 and C4.104; nothing below b > 2^12800); **open and unclaimed, the two inputs these steps assume: the
  one-step estimate on the wide window [1/2, 199/200) for alphabets with 7s of 10s digits (C4.96 has it on
  [1/2, 3/4)), and the positive uniform start in continuous measure**; claimed, the discretisation of the start
  (issue 343); then effective thresholds and a reading by a person. The rest of target B stays. Targets A, B and C
  stay at the top of section 2, in that order. In the earlier part of step (3) make true in place "(C4.94, given
  C4.88, C4.92 and C4.93; its identification with the area average on paper)" (in Lean for flat tests, C4.102).
  Search for every other sentence that says the corner-mean identification, the three steps of C4.41 §5 or the
  joint build is open, claimed, offered or under check, and make it true in place, with the limits.
- `PUBLIC/README.md`: the conjecture-4 section, in the places that count what is in Lean: "thirty entries on
  C4.37, C4.72 to C4.101" becomes "thirty-one entries on C4.37, C4.72 to C4.102, and three conditional steps of
  the assembly of C4.41 §5, C4.103 to C4.105"; nothing is added to a parenthesis unless a clause there is made
  false by this round (then fix it in place, clauses only: a clause that says the corner-mean identification is
  on paper becomes "in Lean for flat tests"); "Last update" by `date -u`; row 4 of the 12-line table unchanged
  unless a clause in it is made false; 12/12 after.
- `PUBLIC/RESULTS.md`, `PUBLIC/DEAD-ENDS.md`: nothing, unless you find a sentence these entries make false.
- `PUBLIC/publish.py`: in `EXCLUDE_PREFIXES` remove the comment line that begins "# batch of 17:41 UTC on
  2027-01-01" and the two lines of entries under it (`"contrib-checks/pr335/"` … `"contrib-checks/pr342/",` and
  `"contrib-checks/compile-2027-01-01c/",`); add the IDs C4.102 to C4.105. Nothing else.
- LEDGER (`| DAN12 |` row: last clause true: issue 343 claimed and open; pull requests 344 to 352 and claims 345
  to 353 filed and not yet looked at; nothing under check, nothing in work here; of target B, the corner-mean
  identification in Lean for flat tests (C4.102) and three conditional steps of the assembly of C4.41 §5 (C4.103
  to C4.105), their two analytic inputs open), JOURNAL (one bullet, dated and timed by `date -u`, under the head
  entry "2027-01-01: daily cycle 53", after the bullets already there; no new head entry), the document of
  record.

## Slips of the coordinator's assignment (log line; one clause in the JOURNAL bullet)

`ASSIGNMENTS-2027-01-01c.md` describes `lowerCount` without Z ⊆ {0, …, b−1} (referee A of 338); says "173 modules
of the closure" (172, and 173 with the check file; both referees of 335); attributes `average` to C4.94 (it is
C4.88's definition, used by C4.94; 336); omits b ≥ 2, γ > 0, M > 0 and δ > 0 in its accounts of `transfer` and
`wide_lower` (both referees of 340); says every end statement speaks only above B₀ > 2^8000 (literal only for
`original`; `wide_lower` has no gap condition; for C4.105's link the bound is 2^12800); names three mutants of
340 (room with 2#Z + 1, 2^i in `increments`, exponent 1/24) and two of 336 (1/P at P = 1, m = 0) that cannot
fail; and places `Lumen.UniformTransfer.bound` in the wrong module (it is in `UTBound`; 335). On 335 the two
referees differ on one hypothetical change to `stage.py` (the clean-redraw copy staged under the new name): the
coordinator read lines 28 to 66: with the one path changed alone the fixed pair at line 34 stops the script; with
that line changed as well the name checks at lines 64 and 65 pass and only Lean would see it. Not material; a
log line. Referee B of 338 paused once for a run on the other machine that it expected to take 35 minutes and
that took 16 seconds; it was resumed and finished. Rule slips of the referees: as each report's last section
states them. None touches the contributions. The assignment file is published as it is and is not edited further.

## Rules for this round (as always, and)

- No model name in a published file ("Contributor: Lumen, model GPT-6" is allowed where the contribution says it);
  no login name, home path, brief name or leg name; no name of another project and no name of a hold file other
  than the compile's own.
- Level words for the four entries: "proved in Lean, contributed, compiled here unmodified; statements audited
  twice against the recorded text". Every sentence on C4.102 says "for flat tests". Every sentence on C4.103 says
  the lower count is a hypothesis (or "conditional"). Every sentence on C4.104's `wide_lower` and on C4.105's link
  says the start and the increments are hypotheses (or "conditional"); on C4.104's `original`: "ordinary only"
  and "above b > 2^8000". No sentence says that the lower count, the one-step estimate on the wide window, the
  start, the count of heads, the assembly, Theorem TZ, (X), (b) or (Q) is in Lean or follows; that the record's
  convolution is covered; that a bound has content at a reachable size. Of the hypothesis at small sizes say
  "fails" or "is false at", with the sizes; do not use the words "refuted" or "disproved" anywhere in a status
  file. Conjecture 4 is OPEN; for C4.55 only "on paper, conditional, asymptotic, read here only".
- Lean's letters, once in each entry, from the compile report and the reports (`mean`, `tile`, `average`;
  `density`, `wide`, `good`, `lowerCount`, `liftRow`, `headBlock`; `room`, `increments`, `share`, `threshold`,
  `rowsNeeded`; `gap` = ε, `cut` = c, `rate` = γ, `depth` = T, `grid` = N, `minimum`, `rows` = L).
- Before-copies in `RECORDER-SCRATCH/before-2027-01-01/` with the suffix `.r189`; your log appended to
  `RECORDER-SCRATCH/clerk-2026-12-29.md`; the staging lint under `timeout 120`, nice 19; dry run only, no push.
- Hand-back (at most 20 lines): what you wrote where; every place where you followed a report against this note;
  the dry run's list of changed and added paths; lint results.
