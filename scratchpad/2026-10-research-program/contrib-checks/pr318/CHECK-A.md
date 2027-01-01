# PR 318 (`paired-replacement`, claim 317): referee A

Written 2027-01-01 (report begun 06:08 UTC by `date -u`). Lean not compiled by me. Method A: the Lean sources
and the notes read line by line, every step re-derived, every constant recomputed in exact arithmetic; own
programs in `A/` (`checks318.py` with `checks318.out`, `sizes318.py` with `sizes318.out`); `A/FIRST.md` written
from the record and the statement before the proof was read. The statements of pull requests 314 and 316 are taken
AS GIVEN (read, not refereed).

## Verdicts

- **`root_loss`: PROVED AS STATED**, for every real B ≥ 1, x ≥ 0, C ≥ 0 (no record parameter).
- **`combine`: PROVED AS STATED**, for every B ≥ 1, x ≥ 0, C ≥ 0, D ≥ 0 and any real A.
- **`paired`: PROVED AS STATED, given the statements `translated_test`, `record_params`, `step_size` of 314 and
  `translation`, `bounded`, `digits` of 316** (and the recorded C4.88 `prepared_test`). No error, no gap in Lean.
- **First item for the record: a difference between the Lean statement and display (5), closed on paper only.**
  Lean's f is φ minus the EQUAL-WEIGHT MEAN OF φ AT THE b² LOWER-LEFT CHILD CORNERS of the parent of z
  (`differenceTest`, C4.88); the record's f is φ minus the AREA average over the parent. They agree for every test
  of the class (checked completely below, and on 333 parents and 858 points in exact arithmetic), under the
  floor (lower-left-closed) convention for "half-open"; **this identification is NOT in Lean.** It was already
  recorded on paper at C4.88 ("the Lean f is the record's φ − Πφ on paper").
- Nothing found that should stop the recording. Scan of the brief's rule 5 over `PRLoss.lean`, `PRRecord.lean`:
  no hit. `check.py` and `reproduce.sh` read, not run: they compute and compile only (`reproduce.sh` offers
  `lake exe cache get` under `GET_CACHE=1`, as the assignment expects; `git archive` of the two pinned PR commits).

## The statements as read (namespace `Lumen.Replacement`, 3 theorems by my count)

- `root_loss`: 1 ≤ B, 0 ≤ x, 0 ≤ C, ‖z‖² ≤ C·B^(−3x) ⇒ ‖z‖ ≤ √C·B^(−(x/2)).
- `combine`: 1 ≤ B, 0 ≤ x, 0 ≤ C, 0 ≤ D, ‖p − a‖ ≤ A·B^(−(x/2)), ‖p − z‖ ≤ D·B^(−x), ‖z‖² ≤ C·B^(−3x)
  ⇒ ‖a‖ ≤ (A + D + √C)·B^(−(x/2)).
- `paired`: b ≥ 2, c > 0, γ > 0, 100γ < min(c, 1 − 4c), ⌈100/γ⌉₊ ≤ i ≤ d ≤ b/10 (natural division),
  b^((1−c+6γ)d) ≤ N, any real ξ, `UnitTest φ`, `Flat (b^m) φ`, `Shift.bounded R N ξ U` (m = `splitIndex c i` =
  ⌊ci⌋₊, R = `level b i c` = b^(i−m)) ⇒ ‖`empirical N ξ` (t ↦ U(`Shift.digits R t`)·`differenceTest b m φ`
  (`torus (curve R t)`))‖ ≤ ((64 + 36π²) + (32 + 40π + 36π²) + √(16π² + 1024π + 837))·b^(−(γi/2)).
- Unfolded from the printed definitions: `empirical N ξ g` = (Σ_{j ∈ W} g((j+ξ)/N))/#W, W = `window ξ N (1/2)
  (1/4)` = Ico(⌈N/2 − ξ⌉, ⌈3N/4 − ξ⌉), i.e. the j with (j+ξ)/N ∈ [1/2, 3/4) (`mem_window`, N > 0); `digits R t` =
  (⌊Rt²⌋, ⌊Rt³⌋); `torus` = componentwise `Int.fract`; `differenceTest b m φ` = `residual (b^(m−1)) b φ`: on
  [0,1)², φ(z) − b^(−2)·Σ_{a ∈ [0,b)²} φ((a + b·u)/(b^(m−1)·b)) with u = (⌊b^(m−1)z₁⌋, ⌊b^(m−1)z₂⌋) (`toNat`),
  zero off [0,1)²; `UnitTest φ`: ‖φ‖ ≤ 1 on [0,1)²; `Flat B φ`: φ(z) = φ(w) for z, w in [0,1)² with equal
  ⌊Bz₁⌋, ⌊Bz₂⌋; `bounded R N ξ U`: ‖U(digits R ((j+ξ)/N))‖ ≤ 1 for j ∈ W (realized pairs only).
- The compile's `Check314.log` (present at 06:04 UTC) prints `record_params`, `step_size`, `translated_test`,
  `prepared_test`, `differenceTest`, `UnitTest`, `steps` exactly as I read them, each on the three standard axioms.
  **`Check318.log`, `Check316.log` and `REPORT.md` were not there** when I listed the folder once (06:04 UTC): no
  comparison for 318 or 316; the axiom audit of `paired` is the compile's to report.

## 1. Proved as stated (step by step)

- `root_loss`: ‖z‖ = √(‖z‖²) ≤ √(C·B^(−3x)) = √C·√(B^(−3x)) (needs C ≥ 0) = √C·B^(−3x/2) (needs B > 0)
  ≤ √C·B^(−x/2) since −3x/2 ≤ −x/2 ⇔ x ≥ 0 and t ↦ B^t is nondecreasing ⇔ B ≥ 1. Each hypothesis is used and
  none can be dropped (B < 1 or x < 0 reverses the last step). Lean's four lines are exactly these.
- `combine`: a = (a − p) + (p − z) + z; ‖a − p‖ = ‖p − a‖ (`norm_sub_rev`, the orientation of h₁); ‖p − z‖ ≤
  D·B^(−x) ≤ D·B^(−x/2) (D ≥ 0, B ≥ 1, x ≥ 0); ‖z‖ ≤ √C·B^(−x/2) by `root_loss`; two triangle inequalities.
- `paired`: h₁ = 7th conclusion of `prepared_test` at G j = U(digits R ((j+ξ)/N)); h₂ = `Shift.translation` at
  H = `steps (b^(γi)) (R/N)`; h₃ = `translated_test` at U'(t) = U(digits R t), rewritten by the 1st conclusion of
  `prepared_test` (`poly D a = smooth q D f`, used right to left: `smooth` → `poly`) and −3γi = −3(γi); then
  `combine` with B = b, x = γi, A = 64 + 36π², D = 32 + 40π + 36π², C = 16π² + 1024π + 837. The three terms
  p, z must be the same Lean terms in h₁, h₂, h₃ for `combine` to typecheck: see the glue below.

## 2. The object: display (5) of C4.37 §3, item by item

| Item | Record (5) | Lean `paired` | |
|---|---|---|---|
| tests | φ bounded by one, constant on the half-open squares of side b^(−m) (torus) | `UnitTest` + `Flat (b^m)`, φ read on [0,1)² only, floor convention | same (convention: see (b)) |
| difference | φ − Πφ, Πφ = area average on the parent of side b^(1−m) | φ − equal-weight mean at the b² child corners | same on paper, NOT in Lean |
| multiplier | G(t), \|G\| ≤ 1, a function of the first r digits of t², t³ | U(⌊Rt²⌋, ⌊Rt³⌋), R = b^r, \|U\| ≤ 1 on realized pairs | same class; Lean asks less (realized pairs) |
| average | grid t = (j+ξ)/N in [1/2,3/4), 0 ≤ ξ < 1, real N > 0, normalised | same window, any real ξ, divided by #W | same (ξ ∈ ℝ: more, trivially) |
| shift | none in (5) | none: no new shift is averaged (H lives inside the proof only) | same |
| exponent | b^(−γi/2) | b^(−γi/2) | same |
| constant | implied, may depend on c, γ | C₀ = 96 + 40π + 72π² + √(16π² + 1024π + 837), absolute | more (explicit, absolute) |
| uniformity | in ξ, N, d, G, φ | ∀ ξ, N, d (hypotheses), U, φ; fixed C₀ | same |
| range | b sufficiently large, T ≤ i ≤ d ≤ b/10, N ≥ b^((1−c+6γ)d) | explicit hypotheses, T = ⌈100/γ⌉ (the record's example) | more (explicit) |

- The multiplier: t², t³ ∈ [1/4, 27/64) ⊂ [0, 1), so ⌊b^r t²⌋ ∈ [0, b^r) encodes exactly the first r
  fractional digits of t², leading zeros kept, the floor at terminating expansions (the record's §1 convention).
  The hypothesis z_* ≥ 3b/4 of the Transfer is not used by (5); Lean has none.

## Point (b): the corner mean is the area average (paper argument checked completely)

Let m ≥ 1 (`split_gap`: 0 < `splitIndex c i` in the range; otherwise b^(m−1) with natural subtraction would be 1
and the "parent" side 1 would not be b^(1−m)). P = b^(m−1), B = Pb = b^m. For z ∈ [0,1)² put u = ⌊Pz⌋ ∈ [0,P)²;
the parent Q_u = [u₁/P, (u₁+1)/P) × [u₂/P, (u₂+1)/P) is the unique lower-left-closed square of side b^(1−m)
containing z (these partition [0,1)², P an integer). Its children C_a = Π_k [(bu_k+a_k)/B, (bu_k+a_k+1)/B),
a ∈ [0,b)², are disjoint, cover Q_u, have area B^(−2) each. The corner c_a = (bu+a)/B lies in C_a (lower-left
point, included) and in [0,1)² (bu_k + a_k ≤ b(P−1) + b − 1 < B); ⌊B·c_a⌋ = bu + a exactly. By `Flat (b^m)`, φ
equals φ(c_a) on all of C_a. So φ is a step function on Q_u (finitely many rectangles, integrable) and
(1/|Q_u|)∫_{Q_u} φ = Σ_a B^(−2)·φ(c_a)/P^(−2) = b^(−2)·Σ_a φ(c_a), which is Lean's average. z itself is read
as φ(z) in both. Boundary points (z on a grid line, z a corner, z = 0) change nothing: u and the child of z are
both given by floors, and both objects are defined pointwise. The torus point is always in [0,1)², so the
`InSquare` branch is taken and values of φ outside [0,1)² are never read.

- Exact checks (`checks318.out`): 11 pairs (b, m) up to b^m = 36, 3 random flat tests each (values including 0,
  ±1, ±i and non-unit rationals), every parent (333) and 858 points (parent corners, grid lines, 0, just below 1,
  random) — Lean's corner mean equals the exact area integral (rectangle intersection, parent located by search,
  not by floor) in all cases.
- Tests that are not flat at b^(−m) differ: φ = z₁ (b = 3, m = 2): 4/9 against 1/2, difference 1/(2b^m);
  φ = (−1)^⌊b^(m+1)z₁⌋ (b = 2, m = 2): 1 against 0.
- **The convention matters**: a test constant on upper-right-closed cells (k/B, (k+1)/B] gives 1/9 against 0
  (b = 3, m = 2, parent (1,1)); the corner then reads the neighbouring child. The record says only "half-open";
  its §1 ("Use floors at terminating expansions") fixes the lower-left-closed reading, which is Lean's. Sample
  points do hit grid lines (100 fine hits in the control grid), so this is not a null-set matter on the sample.
- m = 0 is outside the range; there a flat test is constant and Lean's f is 0 (consistent, degenerate).

## Point (c) and (d): the glue

- **Sample and normalisation**: `ProductTest.test W Z G f` = (Σ_{j∈W} G j·f(Z j))/#W with Z j = `Strips.points R N
  ξ j` = `torus (curve R ((j+ξ)/N))`; `Sampled.empirical N ξ g` = (Σ_{j∈W} g((j+ξ)/N))/#W; W is in both
  `window ξ N (1/2) (1/4)` (`Shift.W N ξ` is an abbreviation for it). With G j = U(digits R ((j+ξ)/N)) the
  two are the same term, same cardinality. No new shift is averaged in the end statement.
- **Multiplier hypotheses**: `prepared_test` asks ∀ j ∈ W, ‖G j‖ ≤ 1 — at that G this is `Shift.bounded`
  unfolded; `translation` takes `bounded` itself; `translated_test` asks ∀ j ∈ W, ‖U'((j+ξ)/N)‖ ≤ 1 with
  U' = U ∘ digits R — again `bounded` unfolded. All three are met by boundedness on realized pairs only.
- **Polynomial**: F = `poly D a`, D = `cutoff b i c γ`, a = `coeff q D f`, q = `meshSize b m D`, f =
  `differenceTest b m φ`; `Small F` and the Lipschitz bound 8πD(|Δz₁| + |Δz₂|) (2nd and 3rd conclusions of
  `prepared_test`) are `Small` and `Sampled.Regular D F` by unfolding; h₃ is about `smooth q D f` and is moved to
  `poly D a` by the function equality. Same polynomial in h₁, h₂, h₃.
- **Step count**: `step_size (record_params …)` gives 0 < H and H·|R/N| ≤ (b^(γi))⁻¹ for H = `steps (b^(γi))
  (R/N)` = ⌊(b^(γi))⁻¹/(R/N)⌋₊; |R/N| = R/N by `Params.hb` (R/N > 0); (b^(γi))⁻¹ = b^(−(γi)) (`rpow_neg`, b ≥ 0).
  That is `translation`'s hypothesis `H·(level/N) ≤ b^(−(γi))`, and its H is the H of `translated_test`
  (`steps (b^(γi)) β`, β = R/N). Both translated averages are `meanShift H (R/N) F t (torus (curve R t))`.
- **Multiplier in the translated terms**: U reads the ORIGINAL pair digits R t in both terms of h₂ and in h₃;
  no multiplier at a shifted time occurs. Good.

## Point (e): the notes' obstruction

For even b, φ(z) = (−1)^⌊b^m z₁⌋ is flat, its corner mean on each parent is b^(−2)·b·Σ_{a<b}(−1)^(bu₁+a) = 0, so
f = φ and a multiplier equal to φ(z(t)) gives E[U·f] = E[φ²] = 1 on every nonempty sample. Verified exactly
(`checks318.out`): value exactly 1 for (b, m) = (2,1), (2,2), (4,1), (4,2), (6,1), (10,1); for odd b 22/25, 1,
56/61 (the corner mean is no longer zero). Such a multiplier is not a function of k (two sample points with one k
and different signs found in 8 of 9 cases; at b = 2, m = r = 1, N = 64 the sign happens to be a function of k and
the best admissible U also gives 1: tiny sizes carry no claim). For comparison, the best admissible U(k) gives
0.12 to 0.62 on these samples. **Correction of a wording**: for even b, ⌊b^m z₁⌋ mod 2 is the parity of the LAST
(i-th) digit of t², not of the first digit after the prefix (equal only when m = 1, the case of `check.py`). A
multiplier reading only digit r + 1 (m ≥ 2) is constant on parents and gives 3/16, 1/15, 7/50 on my samples,
not 1. What it shows: (5) cannot hold uniformly for multipliers that read the digit that φ reads; the restriction
of G to the first r digits (Lean: to a function of k) is necessary, not an artefact of the proof.

## 3. Hypotheses, jointly satisfiable, the range

All hypotheses listed above. They hold together, e.g. c = 1/5, γ = 100/50001 (100γ = 10000/50001 < 1/5),
i = d = 50001 = ⌈100/γ⌉, b = 500010 (b/10 = 50001), N = b^((1−c+6γ)d); there γi = 100 exactly. Any admissible
point has γ < 1/500, i ≥ 50,001, b ≥ 500,010 (d ≤ ⌊b/10⌋). **Size**: the bound is C₀·b^(−γi/2) with γi ≥ 100,
C₀ ∈ [997.17441059546, 997.17441059548] (`sizes318.out`, π bracketed to 10^(−14)); at the point above it is
C₀·500010^(−50) ≈ 10^(−281.95) (before relaxation the root term is √C·b^(−150) ≈ 10^(−853.0)). It is below the
trivial bound 2 (|U| ≤ 1, |f| ≤ 2) at every admissible point (C₀/2 < 2^50 ≤ b^(γi/2)). No content at a
reachable size: the range itself begins at b = 500,010. The generic lemmas hold for all B ≥ 1, x ≥ 0.

## 4. Constants

(64 + 36π²) + (32 + 40π + 36π²) = 96 + 40π + 72π² (identity checked in exact arithmetic); C₀ as above; the
three input constants are those printed in `prepared_test` (C4.88), `translation` (316) and `translated_test`
(314); the relaxation b^(−γi) ≤ b^(−γi/2) and b^(−3γi/2) ≤ b^(−γi/2) need only b ≥ 1, γi ≥ 0.

**Mutants** (own): (1) `Flat` dropped: FAILS (the statement becomes false): φ = indicator of the sample points
that are not child corners has corner mean 0 and left side #(non-corner points)/#W; with ξ transcendental
(e.g. e − 2) and N an integer, t is transcendental, so no sample point is a corner (b^i t² ∉ ℤ) and the left
side is exactly 1 > C₀b^(−γi/2) at EVERY admissible point; exact small cases give 1 (3 of 3). (2) `bounded`
dropped: the left side is homogeneous in U, so the statement fails as soon as one admissible pair gives a
nonzero left side (nonzero in both small exact cases computed); a nonzero instance at the range is not proved
by me. (3) exponent −γi: the proof fails at h₁ (`prepared_test` gives only −γi/2); the mutated statement is not
shown false: room, not a pass. (4) a test constant on parents: f ≡ 0 (exact, 729 points), left side 0: the
mutant cannot fail: room. (5) the root step at B < 1 or x < 0 fails (see §1).

## 5. Rules of claim 317 (issue read with `gh issue view`, read only)

- Explicit absolute constant times b^(−γi/2): met. Same scale hypotheses, `UnitTest`, `Flat`, boundedness only
  on realized pairs: met. Audit of the parent average and sample conventions: done in the notes, on paper: met
  (the corner/area identification is external to Lean, as the notes say).
- Kill rules: no extra parameter assumption (the hypotheses are those of `prepared_test`): met; different
  centering: the centering is the corner mean, equal in value to the record's on the class (paper): met with
  that caveat; different sampling law: none: met; bound on unrealized prefixes: none: met; growing loss: none: met.
- Floor step (`steps` = ⌊G⁻¹/β⌋₊), orientation of differences (`norm_sub_rev`), square-root exponent (−3x/2 →
  −x/2): checked: met. Controls with negative shifts (ξ = −1/4, −3), boundary hits, complex and constant tests,
  varying multiplier, failure without the prefix restriction: present in `check.py`: met (its failure control uses
  R = 1, m = 1 and does not evaluate `differenceTest`; my own version does, value exactly 1). Axiom audit: the
  compile's (not yet reported).

## 6. Contributed controls, own code (not the contributor's)

Same case grid (b ∈ {2,3,4}, m ∈ {1,2}, r ∈ {0,2,3}, N ∈ {32, 113/2}, ξ ∈ {0, −1/4, −3}, constant or not),
Lean's definitions written from the printouts: 216 cases, fine hits 100, coarse hits 40, varying multipliers 144,
nonreal sums 104, constant tests exactly 0 — all five numbers reproduced. Floor checks of `steps`: 36 of 36,
H = h − [offset < 0]. The three sign controls: reproduced in substance by my own cases (different parameters),
not number by number. "Direct full digit slicing agreed on all 216 cases": my own (b) check is the independent
counterpart (corner mean = exact area integral).

## 7. Differences from the recorded text

- The difference test: corner mean for area average — **narrower in form, equal on paper** for the class
  (lower-left-closed convention); not in Lean.
- Multiplier bounded only on realized pairs — wider (harmless). ξ any real — wider (equivalent).
- Explicit absolute constant C₀ < 997.18 and explicit range — explicit constant.
- Finite smoothing route (C4.84 to C4.88 node sum, not the record's convolution) and the sampled route of C4.90,
  C4.91 behind 314 — a different proof of the same display; no sentence of §3 other than (5) is replaced here.

## 8. Dependence; what the record may state

Used (by name, with hypotheses as printed): C4.88 `prepared_test` (the record's hypotheses, `UnitTest`, `Flat
(b^m)`; conclusions 1, 2, 3, 7), `differenceTest`, `UnitTest`; C4.85 `Flat`, `test`, `smooth`, `Small`; C4.90
`empirical`, `Regular`; C4.80 `level`, `splitIndex`, `cutoff`; C4.76 `window`, `sample`; C4.81 `torus`, `curve`,
`poly`; C4.82 `points`; C4.84 `meshSize`; C4.86 `coeff`; C4.89 `meanShift`. Of 314: `record_params`,
`step_size`, `translated_test` (definitions `steps`, `Params`). Of 316: `translation`, `bounded`, `digits` (`W`).
If `prepared_test` were withdrawn, `paired` falls (h₁ and the function equality); if any of the three of 314,
`paired` falls (H and h₃); if `translation`, `paired` falls (h₂). `root_loss` and `combine` stand in every case.
Doubts about 314 or 316 statements: none from reading them.

**The record may state**: in Lean, given C4.88 (and through it C4.80 to C4.87) and the end statements of pull
requests 314 and 316 named above: under the hypotheses of C4.37 §1 (b ≥ 2, c, γ > 0, 100γ < min(c, 1 − 4c),
⌈100/γ⌉ ≤ i ≤ d ≤ b/10, N ≥ b^((1−c+6γ)d)), for every real ξ, every φ with |φ| ≤ 1 on [0,1)² constant on the
lower-left-closed squares of side b^(−m) (m = ⌊ci⌋) and every U bounded by one on the realized pairs
k = ⌊b^(i−m)(t², t³)⌋, the sample mean over t_j = (j+ξ)/N ∈ [1/2, 3/4) of U(k)·(φ(z) − b^(−2)·Σ_a φ(child corner
a of the parent of z)) is at most C₀·b^(−γi/2), C₀ = 96 + 40π + 72π² + √(16π² + 1024π + 837) < 997.18; ON PAPER
the corner mean is the area average over the parent, so this is display (5) of C4.37 §3 with an explicit absolute
constant, for the finite smoothing construction; range from b = 500,010, i = 50,001. **It must not state**: that
the identification with the area average is in Lean; §4 (the clean indicator, the redraw, the recursion), (1) or
the stable form; a bound for tests not flat at scale b^(−m) or for multipliers reading digits beyond the first r;
anything about conjecture 4, which is OPEN.

## 9. Anything that should stop the recording

Nothing in 318 itself. The recording waits for the compile of `PRRecord` (and the axiom print of `paired`) and
for the checks of 314 and 316, on whose statements `paired` rests.

## Own conduct

No contributed script run; no git command on the working copy; nothing computed on the M4 (my checks take
under a second on ivory, niced, under `timeout 20`); nothing written under `/tmp`; nothing of the other referee
read. Compile folder listed once (06:04 UTC).
