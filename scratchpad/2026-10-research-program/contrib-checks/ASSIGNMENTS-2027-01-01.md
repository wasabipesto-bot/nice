# Assignments, 2027-01-01 (pull requests 314, 316, 318, 320 and 322; merged 05:48 UTC on 2027-01-01, public repository at `200be1ce`; written 05:53 UTC on 2027-01-01)

Brief: `contrib-checks/BRIEF-CHECK.md`. **The opening paragraph of `contrib-checks/ASSIGNMENTS-2026-12-31c.md`
(its lines 3 to 8, with the parts of the earlier files it names: machines and rules, formalisations, the two
referees' methods, `FIRST.md`, the compile report, "What is recorded", "Verdicts") is in force word for word**,
with two changes: up to five other referees share the M4 in this batch (the busy count decides, not this
sentence), and the compile report of this batch is `contrib-checks/compile-2027-01-01/REPORT.md` (the statements
as Lean prints them are in its `logs/Check314.log` to `Check322.log`); if it exists when your verdicts are
written, compare it with your reading and say so; do not wait for it.

| Pull request | Claim | Topic folder | Files (lines) | Reports | M4 folders |
|---|---|---|---|---|---|
| 314 | 313 | `translated-test` | `NOTES.md` (161), five Lean modules (293: `TTFloor` 47, `TTScales` 68, `TTModes` 61, `TTSpectrum` 60, `TTRecord` 57), `check.py` (98), `reproduce.sh` (87) | `contrib-checks/pr314/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr314-a/`, `-b/` |
| 316 | 315 | `sample-shift` | `NOTES.md` (147), seven Lean modules (397: `SHEnds` 64, `SHGeometry` 54, `SHPrefix` 58, `SHPoint` 58, `SHAverage` 46, `SHCompare` 55, `SHRecord` 62), `check.py` (95), `reproduce.sh` (74) | `contrib-checks/pr316/…` | `~/claude/contrib-check-pr316-a/`, `-b/` |
| 318 | 317 | `paired-replacement` | `NOTES.md` (111), two Lean modules (68: `PRLoss` 33, `PRRecord` 35), `check.py` (73), `reproduce.sh` (103) | `contrib-checks/pr318/…` | `~/claude/contrib-check-pr318-a/`, `-b/` |
| 320 | 319 | `clean-redraw` | `NOTES.md` (111), four Lean modules (165: `CRMean` 44, `CRAtom` 30, `CRSigns` 41, `CRRecord` 50), `check.py` (86), `reproduce.sh` (95) | `contrib-checks/pr320/…` | `~/claude/contrib-check-pr320-a/`, `-b/` |
| 322 | 321 | `clean-step` | `NOTES.md` (108), seven Lean modules (361: `CSClean` 62, `CSSlice` 73, `CSCount` 40, `CSAddress` 38, `CSChild` 59, `CSMean` 47, `CSRecord` 42), `check.py` (87), `reproduce.sh` (93) | `contrib-checks/pr322/…` | `~/claude/contrib-check-pr322-a/`, `-b/` |

At most 250 lines a report. Do not read the other referee's files before your own verdicts are written. **Treat
every claim as wrong until you have checked it.** Where this file names a case as "failing" or "holding", or gives
a number or a namespace, that is the coordinator's expectation and may be wrong (the coordinator's last
assignment file had three wrong namespaces): find out and say which it is.

## What is recorded, in addition

The first part of the section of this name in `contrib-checks/ASSIGNMENTS-2026-12-31c.md` (its lines 19 to 47: the
chain to the nine common questions, the range paragraph, the recorded text and the common objects of the earlier
files, the entries C4.86 to C4.89 and the paragraph that begins "None of this is the transfer estimate") is in
force: the nine questions are answered by both referees for each pull request, each in a section of its own.
Recorded since (read the entries C4.88 to C4.91 of `EXPERIMENTS.md` and the statements printed in
`contrib-checks/compile-2026-12-31b/REPORT.md` and `compile-2026-12-31c/REPORT.md` before the Lean of this batch):

- **C4.90** (pull request 310, `contrib/lumen/sampled-diagonal/`, namespace `Lumen.Sampled`): `Regular`,
  `empirical`, `realAvg`, `response` (ρ_k: the SAMPLE mean of |p_k(t_j)|²), `spectrum` (Σ|a_k|²ρ_k); `on_sample`:
  under the hypotheses of `frozen` of C4.89, H ≥ 1, H|β| ≤ b^(−γi), |F| ≤ 2 and the Lipschitz bound 8πD for
  F = `poly D a`: |E_j|A(t_j, Z_j)|² − spectrum| ≤ (1024π + 4)·b^(−3γi); `bounded_test`; `reduction`. On the
  sample, not display (6); the Lipschitz bound a hypothesis there; no bound for ρ_k beyond one.
- **C4.91** (312, `high-lags`, `Lumen.HighLag`): for N ≥ 8, β > 0, K = max(|u|, |v|) > 0, H ≥ 1, 16HβK ≤ N: the
  sampled response is at most 1/H + 832/√(HβK) (`estimate`), and at most 833a when a > 0, aH ≥ 1, a²HβK ≥ 1
  (`saving`). Its hypotheses at the record's parameters were on paper only.

**State of the record on C4.37 §3 and §4 before this batch.** In Lean, for a finite smoothing construction that
is not the record's convolution and on a route that stays on the sample: the estimates of the first two
paragraphs, the coefficient form and energy, the low-frequency bound for the difference test (C4.84 to C4.88),
the translation average and display (4) at frozen times (C4.89), the sampled form of display (6) and the bound
for one sampled response (C4.90, C4.91). NOT in Lean before this batch: the hypotheses of C4.91 at the record's
parameters and the assembly of the sampled form; the translation of the sample with its end loss and Taylor
error (third paragraph); the assembly of (5); the whole of §4 (the clean indicator, the redraw, the recursion);
(1); the stable form; every threshold. **Conjecture 4 is OPEN and nothing here decides it.**

**This batch is a chain offered for exactly those pieces, except (1) and the stable form (claim 323, open).**
314 imports `DCRecord` (C4.88), `STRecord` (C4.90), `HLResponse` (C4.91); 316 imports `STRecord` and through it
C4.76, C4.80 to C4.82, C4.89; 318 imports `TTRecord` (314) and `SHRecord` (316); 320 imports `PRRecord` (318) and
`Letters` of `contrib/lumen/bin-signs/` (C4.46, pull request 225); 322 imports `CRRecord` (320) and `Offsets` of
bin-signs. **All five are merged and NOT refereed and NOT recorded.** Each referee has ONE pull request and takes
the end statements of the earlier pull requests of the chain AS GIVEN, exactly as their Lean sources state them
(read those statements, not their proofs; do not referee them; a doubt about an earlier link is one line of your
hand-back). Every referee says exactly which recorded statements and which statements of earlier links their
pull request uses, with which hypotheses, and which of its statements would stand if each were withdrawn.

**What stays outside Lean, by the notes' own account (check each on paper and say so plainly):** (i) in 318, the
identification of the equal-weight mean over the b² child corners in Lean's `differenceTest` with the record's
area average over the parent; (ii) in 322, the identification of the factor `choices`/b² with the record's
p_i/p_(i−1); (iii) the summation to (1), the stable endpoint and every threshold (not offered).

**The range.** Every end statement of this batch carries the record's hypotheses (b ≥ 2, c, γ > 0,
100γ < min(c, 1 − 4c), ⌈100/γ⌉ ≤ i ≤ d ≤ b/10, N ≥ b^((1−c+6γ)d)): its range begins at b ≥ 500,010 and
i ≥ 50,001. Say so, with the size of each bound at the smallest admissible point. For 320 and 322 the bound is
4^i·C₀·b^(−γi/2) with C₀ = 96 + 40π + 72π² + √(16π² + 1024π + 837): say from which b it is below the trivial
bound (the coordinator expects: only when b^(γ/2) > 4, and since γ < 1/500 that is b above about 10^602; find
out), and say plainly what the statement is worth below that size. The generic lemmas name no record
parameter: say for each from which sizes it holds.

## Pull request 314, `translated-test` (claim 313: the record's scales and the assembly of the sampled form for the translated digit polynomial)

Public declarations (namespace `Lumen.Translated`; 15 theorems, one definition and one structure by a count of
the sources: count them yourself): `steps`, `steps_le`, `steps_lower`, `high_scale` (`TTFloor`); `depth`,
`radius_lower`, structure `Params`, `params`, `record_params` (`TTScales`); `match_response`, `step_size`, `mode`,
`high_mode` (`TTModes`); `split_sum`, `weighted` (`TTSpectrum`); `translated_square`, `translated_test`
(`TTRecord`). **As the source reads:** under the record's hypotheses, `UnitTest φ` and `Flat (b^m) φ`, with
m = `splitIndex c i`, D = `cutoff b i c γ`, R = `level b i c`, β = R/N, H = `steps (b^(γi)) β`,
f = `differenceTest b m φ`, q = `meshSize b m D`: (`translated_square`) `spectrum D H N ξ β (coeff q D f)` ≤
(16π² + 833)·b^(−3γi) AND `realAvg N ξ` of ‖`meanShift H β (smooth q D f) t (torus (curve R t))`‖² ≤
(16π² + 1024π + 837)·b^(−3γi); (`translated_test`) for every U: ℝ → ℂ with ‖U(t_j)‖ ≤ 1 on the window,
‖`empirical N ξ` (U(t)·`meanShift` …)‖² ≤ (16π² + 1024π + 837)·b^(−3γi).

Points beyond the nine:
- (a) **The hypotheses of C4.91 at the record's parameters** (N ≥ 8, β > 0, 16HβK ≤ N, aH ≥ 1, a²HβK ≥ 1 with
  a = b^(−3γi)): which statement proves each (`record_params`, `step_size`, `steps_lower`, `high_scale`, `mode`,
  `high_mode`) and for exactly which K. The boundary: the low set of `weighted` against the radius of C4.88's
  low sum (⌊b^(m/3)⌋, the membership test of C4.87): is every frequency of the box in exactly the set whose
  bound is applied to it (K = ⌊b^(m/3)⌋ and the next integer; b^(m/3) an integer or not)? `split_sum` claims to
  need no nesting of the two sets: check with sets that overlap and sets that leave a gap.
- (b) **`steps G β`** as Lean prints it (the notes: ⌊G⁻¹/β⌋): Hβ ≤ G⁻¹ < (H + 1)β, H ≥ G³ ≥ 1; that this H
  meets the hypothesis H|β| ≤ b^(−γi) of `on_sample` of C4.90 with the same β (sign, absolute value).
- (c) **`match_response`**: `Lumen.Sampled.response` against the response of C4.91: the phase identity, the
  window, the normalisation; for which H, β, k it is stated.
- (d) **`depth`, `radius_lower`**: 5γi + i − m ≤ (1 − c + 6γ)d from γi ≥ 100, ci < m + 1, i ≤ d; 1 + 7γi ≤ m/3
  from 100γ < c: recompute with exact rationals at the edges (γi = 100 exactly, i = d, ci an integer and just
  below one, c near 0 and near 1/4).
- (e) **The constants**: 16π² + 833 (16π²·b^(−10γi) relaxed to b^(−3γi), plus 833·b^(−3γi) times energy at most
  one); 837 + 1024π = 833 + (1024π + 4): recompute.
- (f) **The function equality** of `prepared_test` (`smooth q D f` = `poly D (coeff q D f)`) is what carries
  C4.90's statement about `poly D a` to `smooth`: used in the right direction? Are `Small` and `Regular` here
  the components of `prepared_test` (so the Lipschitz hypothesis of C4.90 is discharged for this F: say so)?
- (g) **What the end statements are and are not**: a bound for the translated average of the prepared polynomial
  of the difference test on the sample; not the translation of the sample (316), not (5) (318), not display (6)
  as an integral, not (1).
Mutants (B all, A at least two): the low set dropped; a = b^(−4γi) in place of b^(−3γi) (which hypothesis
fails); H one larger than `steps`; K at the boundary assigned to the other set; γi just below 100.

## Pull request 316, `sample-shift` (claim 315: the translation of the sample, its end loss and its Taylor error, third paragraph of §3)

Public declarations (namespace `Lumen.Shift`; 21 theorems and 10 definitions by a count of the sources): `W`,
`av`, `enumerate`, `end_loss`, `end_avg` (`SHEnds`); `advance`, `taylor`, `poly_move` (`SHGeometry`); `digits`,
`bounded`, `cap`, `cap_unit`, `stable`, `risk`, `keep`, `original`, `linear`, `control` (`SHPrefix`); `cost`,
`pointwise`, `at_index` (`SHPoint`); `loss`, `one_shift`, `average_linear` (`SHAverage`); `uncap`, `compare`,
`small_cost`, `end_cost` (`SHCompare`); `control_loss`, `scale_bounds`, `translation` (`SHRecord`). **As the
source reads:** (`compare`) for R, N > 0, H/N ≤ 1/4, R·(H/N) ≤ ε, `Small (poly D a)`, `Regular D (poly D a)`,
`bounded R N ξ U`, a nonempty window and H > 0: ‖`empirical` (U(`digits R t`)·F(`torus (curve R t)`)) −
`empirical` (U(`digits R t`)·`meanShift H (R/N) F t (torus (curve R t))`)‖ ≤ `loss D H R N ξ ε` (the notes:
4H/#W + 40πDR(H/N)² + 4p, p the sample probability that a coordinate of Z(t_j) is within 4ε of an integer);
(`translation`) under the record's hypotheses, for any H > 0 with H·(R/N) ≤ b^(−γi) and F = `poly D a` with
`Small` and `Regular`: the same difference is at most (32 + 40π + 36π²)·b^(−γi).

Points beyond the nine:
- (a) **Against the third paragraph of §3, sentence by sentence**: what the record translates (which sample, by
  which shifts), its end loss, its Taylor error, its treatment of the prefix digits; where Lean differs (the
  multiplier reads the ORIGINAL pair of floors in both terms; points near the strips are charged four).
- (b) **`digits`, `bounded`, `cap`, `uncap`**: `digits R t` as Lean prints it (the notes: the componentwise floor
  of R·(t², t³)); `bounded` asks ‖U‖ ≤ 1 only at realized pairs; `cap` replaces values above one by zero: is
  `uncap` exact on the sample, and where are indices outside the window met?
- (c) **`end_loss`, `end_avg`**: the loss 4h for a sequence bounded by two under a shift by h, also for h longer
  than the interval, a singleton, an empty window; the division by #W.
- (d) **`advance`, `taylor`, `poly_move`**: for 0 ≤ t ≤ 3/4, 0 ≤ s ≤ 1/4, Rs ≤ ε: each coordinate of R·P moves
  by at most 4ε (recompute the extremes); the remainders Rs² and Rs²(3t + s), their sum at most 5Rs²; the wrap
  (periodicity of the polynomial: the Lipschitz bound is applied to unwrapped points); the shift by h steps of
  the grid is t_j + h/N and the linear part is hβ(2t, 3t²) with β = R/N: signs and the order of h.
- (e) **`stable`, `risk`, `keep`, `control`**: the strips are closed (distance at most 4ε, equality included)?
  The hypothesis `hp` of `control_loss` is `probability R N ξ 1 (4ε) ≤ 9π²ε`: is that exactly what `coarse` of
  C4.82 gives at the record's parameters with ε = b^(−γi) (which event, which scale, which width)?
- (f) **The constants** 32 (4H/#W with #W ≥ N/8 and H/N ≤ ε), 40π (ε² ≤ ε), 36π² (4·9π²); `scale_bounds`
  (8 ≤ R, D ≤ R, G⁻¹ ≤ 1/4) from the structure `Scale` of C4.80 as Lean prints it.
- (g) **What it is not**: it bounds a difference for any polynomial with the two hypotheses; the smoothing error
  and the bound for the translated average are elsewhere; not (5).
Mutants: the strip term dropped (the notes give a counterexample at R = 5, t = 63/100, s = 1/100: verify it);
open strips; a multiplier that reads one finer digit; H/N above 1/4; t up to 1; values bounded by one in
`end_loss` with the constant 2.

## Pull request 318, `paired-replacement` (claim 317: display (5) of §3 in a finite parent-average form, on the sample)

Public declarations (namespace `Lumen.Replacement`; 3 theorems): `root_loss`, `combine` (`PRLoss`); `paired`
(`PRRecord`). **As the source reads:** under the record's hypotheses, `UnitTest φ`, `Flat (b^m) φ` and
`Shift.bounded (level b i c) N ξ U`: ‖`empirical N ξ` (U(`Shift.digits R t`)·`differenceTest b m φ (torus (curve
R t))`)‖ ≤ ((64 + 36π²) + (32 + 40π + 36π²) + √(16π² + 1024π + 837))·b^(−γi/2).

Points beyond the nine:
- (a) **Against display (5) word for word**: the record's tests (which class), its multiplier (a function of
  which digits), its average (which sample, which shift), its exponent and constant, its uniformity (in ξ, N,
  d, Z): say for each whether Lean's statement has it, has more, or has less.
- (b) **The identification (i) above**: `differenceTest b m φ` as Lean prints it (C4.88) against the record's
  difference (the test minus its AREA average over the parent square of side b^(1−m)). The notes argue on paper
  that for `Flat` φ the two agree (m ≥ 1 by `split_gap`; b² children of equal area; each lower left corner lies
  in its own half-open child). Check that argument completely (boundary points, the corner convention, φ only
  defined or bounded on [0, 1)²) and state that it is not in Lean.
- (c) **The glue**: the three inputs are the last component of `prepared_test` (C4.88: the smoothing bound with
  a multiplier given on sample indices: is its multiplier hypothesis exactly `Shift.bounded` unfolded?),
  `Shift.translation` (316) at H = `steps`, and `translated_test` (314) with U(t) = U(`digits R t`); `combine`:
  a = (a − p) + (p − s) + s, b^(−x) ≤ b^(−x/2), √(C·b^(−3x)) ≤ √C·b^(−x/2): for which b and x.
- (d) **Same sample, same normalisation**: the notes say `ProductTest.test` and `Sampled.empirical` divide by the
  same cardinality and that no new shift is averaged: check from the printed definitions.
- (e) **The notes' obstruction** (a multiplier reading the sign of the first fine digit makes the left side one
  for even b): verify by computation on small cases, and say what it shows about the prefix restriction.
- (f) **What it is not**: the recursion of §4, (1); a bound for tests that are not flat at scale b^(−m).
Mutants: `Flat` dropped; `bounded` dropped; the exponent −γi in place of −γi/2; a test constant on parents.

## Pull request 320, `clean-redraw` (claim 319: from (5) to the joint clean indicator, §4, at cost 4^i)

Public declarations (namespace `Lumen.Redraw`; 7 theorems and 5 definitions): `delta`, `functional`, `decode`,
`decode_test` (`CRMean`); `corner`, `atom` (`CRAtom`); `clean`, `separate`, `transfer` (`CRSigns`); `cost`,
`redraw`, `paired` (`CRRecord`). **As the source reads:** `delta b m R N ξ p q K` = `empirical N ξ` of
K(p(`digits R t`), q(`address (b^m) z`)) − b^(−2)·Σ over a in `nodes b` of K(p(`digits R t`), q(`combine b u a`)),
with z = `torus (curve R t)` and u = `address (b^(m−1)) z`; `clean F x y` = 1 if `ok F x`, `ok F y` and
`apart x y`, else 0; `cost b i γ` = C₀·b^(−γi/2); (`redraw`) for a finite type D, F ⊆ D and ANY
p: ℤ × ℤ → (Fin n → D), q: `Idx` → (Fin l → D): ‖`delta b m R N ξ p q (clean F)`‖ ≤ 2^(n+l)·`cost`, m, R as in
318; (`paired`) with n = 2(i − m), l = 2m: at most 4^i·`cost`.

Points beyond the nine:
- (a) **Against §4 of the record sentence by sentence**, from (5) to the bound for the clean indicator before
  the extensions are counted: the record's cost at this step, its alphabet and forbidden set, what is redrawn.
- (b) **`clean`, `ok`, `apart`; `Bins.allowed`, `Bins.signs`, `Bins.Sep`, `Bins.Sep.transfer`** (C4.46, recorded)
  as Lean prints them: which statements are used and at which exponent. `separate` says `clean F`/2^(n+l) is a
  fair average over a binary tree of products g(x)·f(y) with real |g|, |f| ≤ 1: verify the identity behind it by
  exhaustive exact enumeration (own code) for small alphabets, lengths and forbidden sets, empty words
  included.
- (c) **`functional`** is real-linear with complex values, and `transfer` is applied to this ONE linear map, so
  observed and refreshed terms use the same product tests: check `map_add'`, `map_smul'` and that nothing is
  assumed about independence of prefix and tail.
- (d) **`corner`, `atom`**: m > 0 (natural subtraction in m − 1); `atom` identifies `delta` on K = g(x)·f(y)
  with the expression bounded by `Replacement.paired` for U = g∘p and φ = `decode b m q f` (`decode_test`:
  `UnitTest` and `Flat (b^m)`): exactly, with `bounded` at realized pairs.
- (e) **`paired`**: 2(i − m) + 2m = 2i needs m ≤ i; the factor 4^i.
- (f) **Size** (see "The range"): say plainly where the bound is below the trivial bound 2 for |`delta`|.
- (g) **The notes' negative control** (independent colourings of the two words give a wrong value): verify.
Mutants: independent colourings; the forbidden set differing between the two terms; cost 2^(n+l−1); m = 0.

## Pull request 322, `clean-step` (claim 321: the one-step recursion of §4 on the actual digit words)

Public declarations (namespace `Lumen.CleanStep`; 23 theorems and 12 definitions): `mark`, `forbidden`, `used`,
`used_le`, `used_full`, `used_ok`, `used_apart`, `joint` (`CSClean`); `readPair`, `letters`, `slot`, `occurs`,
`lower_digit`, `upper_digit`, `lo`, `high`, `join` (`CSSlice`); `add_one`, `choices`, `add_pair` (`CSCount`);
`headPair`, `full`, `position`, `sliced` (`CSAddress`); `last_letters`, `extend`, `observed`, `refreshed`
(`CSChild`); `passAt`, `prob`, `factor`, `pass_cast`, `equal_gap` (`CSMean`); `at_split`, `step` (`CSRecord`).
**As the source reads:** `passAt b i Z t` = 1 if S ⊆ Z and #S = 2i for S = `letters b i (full b i t)`, else 0;
`prob b i Z N ξ` = the sum of `passAt` over `window ξ N (1/2) (1/4)` divided by the count; `choices z n` =
(z − n)(z − n − 1) in natural numbers; `factor b z n` = `choices z (2n)`/b²; (`step`) under the record's
hypotheses, for Z ⊆ `range b`, with `[NeZero b]`: |`prob b i Z N ξ` − `factor b #Z (i − 1)`·`prob b (i − 1) Z N
ξ`| ≤ 4^i·`Redraw.cost b i γ`.

Points beyond the nine:
- (a) **Against §§1 and 4 of the record word for word**: the record's A_i (which sample, the digits of which
  numbers, which alphabet, what "clean" means), its recursion, its factor and its error term. What `prob` is,
  from `full`, `letters`, `readPair` and `Bins.digits` as Lean prints them (the notes: the fraction of grid
  points t_j in [1/2, 3/4) whose first i fractional digits of t² and of t³, 2i digits together, are pairwise
  distinct and all in Z): leading zeros kept, the terminating expansion at a boundary, the order of reading.
- (b) **The identification (ii) above**: `factor` = L·max(0, L − 1)/b² with L = max(0, z − 2(i − 1)); the notes:
  for z ≥ 3b/4 this is the record's p_i/p_(i−1), on paper. Check it against the record's own p_i (its §1) and
  say under exactly which conditions it holds; it is not in Lean.
- (c) **`add_one`, `add_pair`**: exhaustive exact enumeration (own code) for small b, all Z, all used sets: the
  diagonal pairs are in the b² of the denominator and always fail; depleted and empty alphabets.
- (d) **`position`, `sliced`**: ⌊b^(r+m)x⌋ = b^m·⌊b^r x⌋ + ⌊b^m·{b^r x}⌋ for x ≥ 0, also at integer b^r x; that
  this matches `digits R t` with R = b^r and `address (b^m)` of the torus point; `level b i c` = b^(i−m) as a
  real (the rewrite in `step`).
- (e) **`observed`, `refreshed`, `equal_gap`, `at_split`**: the `delta` of 320 with p = `readPair b r ∘ headPair`,
  q = `readPair b (m+1)`, F = `forbidden b Z` equals prob_(r+m+1) − factor·prob_(r+m) exactly: verify on small
  exact cases by direct enumeration of the sample, both terms separately (own code, not the contributed one).
- (f) **Edges**: r = 0, m = 0 in the generic lemmas; Z empty, Z = all digits, #Z < 2i (the range has 2i ≤ b/5).
- (g) **Size and what it is not**: as for 320; the error is absolute, and (1) needs it relative to the main
  term: nothing of that is claimed; not the stable form; not (1).
Mutants: the denominator b(b − 1); a dropped leading zero of the cube; (z − n)² in `choices`; L without the
maximum; the closed window [1/2, 3/4].

## The compile (report `contrib-checks/compile-2027-01-01/REPORT.md`)

The twenty-five contributed Lean modules, unmodified, against our Mathlib, on eventeo in `~/research/compile1228d/`,
in the separate folder `sep264/` where the modules of C4.72 to C4.91 were built (count its modules and those of
the common folder before and after, and say so if a number differs from your last report). READ the five
`reproduce.sh` (do not run them or any contributed script; each offers `lake exe cache get` under a variable:
never that). The scan of the brief's rule 5 over the twenty-five files first, and a check that no new module
name collides with one already built in either folder. Read the import lines first; if a file imports a Mathlib
module, its compiled file must already exist in our copy (if it does not, stop and hand back: nothing of Mathlib
is built or fetched). **`Letters` and `Offsets` (imported by `CRSigns` and `CSClean`) are modules of the recorded
contribution `contrib/lumen/bin-signs/` (C4.46), built in an earlier batch:** find where their compiled files
are; if they are on the path your `sep264/` compiles use, use them after comparing source hashes with the
working copy; if they are not on that path, compile them and what they import, unmodified from the working
copy, into `sep264/` in import order and report it; if a name would then collide with a different module, stop
and hand back. One file at a time under `flock ~/research/pr-lean.lock`, warnings as errors, each in the
foreground with a timeout under ten minutes, each in a call of its own. Imported built modules (`DCRecord`,
`STRecord`, `HLResponse` and whatever else the files import): source hashes compared with the working copy.
Order: `TTFloor`, `TTScales`, `TTModes`, `TTSpectrum`, `TTRecord` (314); `SHEnds`, `SHGeometry`, `SHPrefix`,
`SHPoint`, `SHAverage`, `SHCompare`, `SHRecord` (316); `PRLoss`, `PRRecord` (318); `CRMean`, `CRAtom`, `CRSigns`,
`CRRecord` (320); `CSClean`, `CSSlice`, `CSCount`, `CSAddress`, `CSChild`, `CSMean`, `CSRecord` (322) (correct the
order if the import lines require it; say so); then `Check314.lean`, `Check316.lean`, `Check318.lean`,
`Check320.lean`, `Check322.lean`: `#check` and `#print axioms` of every public theorem (15, 21, 3, 7 and 23 by a
count of the sources: count them yourself and say so if a number differs) and `#print` of every definition and
structure, and besides `#print` or `#check` of the cited declarations (the namespaces are the coordinator's
guesses: give each with the namespace Lean reports): for 314 `prepared_test`, `differenceTest`, `splitIndex`,
`split_gap`, `split_upper`, `split_le`, `meshSize`, `smooth`, `coeff`, `on_sample`, `bounded_test`,
`response_le`, `spectrum`, `realAvg`, `empirical`, the two `response`, `saving`, `estimate`, `record_scale`,
`sample_size`, the structure `Scale`, `cutoff`, `level`, `width`, `meanShift`, `curve`, `torus`, `window`,
`sample`; for 316 besides: `Lumen.Strips.probability`, `coarse`, `window_card`, `mem_window`, `mean_bound`,
`Regular`, `Small`, `poly`, `poly_torus`; for 318 besides: `UnitTest`, `Flat`, `test`; for 320 besides:
`Lumen.Bins.ok`, `apart`, `allowed`, `signs`, `Sep`, `Sep.transfer`, `address`, `nodes`, `combine`, `Idx`; for 322
besides: `Lumen.Bins.digits`. No example file in this batch (no NOTES ends with a Lean block: say so if you find
one). Hold file `~/research/keep-up.compile-2027-01-01` first thing; at the end remove it and run
`bash -l ~/research/scripts/off_if_idle.sh`. The report, AT MOST 250 LINES counted with its blank lines, one
section per pull request: one line per file (exit code, warnings, seconds, first 16 hex digits of the sha256,
the full hashes going to the hash lists); versions; axioms (one line if all are subsets of the three standard
ones, every exception by name); **in full as Lean prints them: `steps`, `Params`, `translated_square`,
`translated_test`; `digits`, `bounded`, `loss`, `compare`, `translation`; `Replacement.paired`; `delta`, `clean`,
`cost`, `redraw`, `Redraw.paired`; `passAt`, `prob`, `choices`, `factor`, `full`, `step`**; every other public
declaration in one line of ordinary mathematics (check every index range, floor, ceiling, natural subtraction,
denominator and normalisation against the printout before writing it); differences from the notes' own
accounts. The full printouts of all are in the logs `Check314.log` to `Check322.log` in any case: say in the
report which are only there. Names that occur in more than one namespace (`paired`, `cost`, `response`,
`window`, `sample`, `bounded`, `digits`): print the namespace wherever you mention one. Never `lake update`, never
`lake exe cache get`, never a `lake build` of Mathlib. Name no other agent's files or work on that machine, and
no other project's files there. If the harness declines the write of the report, the report is returned as text
and not written another way.
