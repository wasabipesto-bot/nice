# Pull request 280 (`contrib/lumen/vertex-shell/`, claim 279): referee A

Written 2026-12-30, 17:56 UTC (from `date -u`). Method A: every line of the six Lean modules read as statements and
proofs, the notes followed step by step, every constant and counting step recomputed by hand and in exact
arithmetic. Lean not compiled by me. My files: `pr280/A/FIRST.md` (written before reading any contributed proof),
`pr280/A/shell_a.py` (own program, standard library, run once on the M4, 23.1 M elementary steps) and its output
`pr280/A/shell_a.out.txt`. Working copy at `26f0a925`; `git diff 17037db3 HEAD` over `vertex-shell`, `fejer`
and `paired-heads` is empty; the six sha256 values match those in the compile logs.

## Verdict

**PROVED AS STATED.** `mem_pairs`, `per_vertex`, `count_pairs` and `shell_bound` are proved as stated, given the
statement `Fejer.vertex_count` of pull request 278, which is merged and not refereed or recorded. I found no
error, no gap and no counterexample, and no difference from the recorded §2.2 that makes the record's sentence
false. The constants are explicit and coarse (room of about 4 in 105; see Q4). One stop condition holds for the
Fourier branch only: it rests on 278, so it may be recorded only once 278 is recorded (Q9).

## 1. End statements (as Lean prints them in `compile-2026-12-30c/logs/Check280.log`; matches my reading)

`Resonant K R β u v` := ↑K ≤ max |u| |v| ∧ max |u| |v| < 2↑K ∧ v ≠ 0 ∧ 1/4 ≤ center u v ∧ center u v ≤ 1 ∧
`Near (2·min β (1/R)) (vertex β v u)`. Here center u v = −↑u/(3↑v), vertex β v u = β↑u²/(3↑v) and
Near ρ x = ∃ z : ℤ, |x − z| ≤ ρ (both from 278, printed in `Check278.log`). `pairs K R β` = the filter of
`Icc (−2K) (2K) ×ˢ Icc (−2K) (2K)` by `Resonant`.

- **mem_pairs** (no hypotheses): p ∈ pairs K R β ↔ Resonant K R β p.1 p.2. Proved: `bounds` gives |u|, |v| ≤ 2K
  from max < 2K, so the square filter loses nothing. **Proved as stated.**
- **per_vertex**: 0 < K, 1 ≤ R, R³ = K, 0 < β, β ≤ 1, every u ∈ s Resonant with v ⇒ #s ≤ 105π²R². The cases are
  `le_total 20 R`, then `le_total β (1/R)`. (i) R ≥ 20, β ≤ 1/R: `small_beta` gives 81R², and 81R² ≤ 100R² ≤ 105π²R²
  since π² ≥ 4. (ii) R ≥ 20, β ≥ 1/R: `fourier_bound`. (iii) R ≤ 20: s ⊆ [−2K, 2K], #s ≤ 4K + 1 ≤ 5K = 5R³ ≤ 100R².
  **Proved as stated**, given `vertex_count`.
- **row_bound / shell_bound / count_pairs**: projection to u is injective on the row p.2 = z, so per_vertex applies
  to each row. The cover of S by the 4K + 1 ≤ 5K rows z ∈ [−2K, 2K] uses `cover`, which allows overlaps. That gives
  5K·105π²R² = 525π²R⁵ with K = R³. **Proved as stated.**

Every intermediate statement (21 theorems) I re-derived: `bounds`, `denominator` (|u| = 3|v|·t ≤ 3|v| ⇒
K ≤ max ≤ 3|v|; |v| ≤ 2K), `phase_size` (X = −βu·t, so |X| ≤ β|u| ≤ 2βK), `spacing`, `cover`, `box_size`,
`box_bound`, `short_interval`, `local_bound`, `spacing_bound`, `small_beta`, `cutoff`, `curvature`, `roots`,
`cost_bound` and `fourier_bound`. The details are under (b). In each I checked that the linear arithmetic closes
with exactly the facts it is given.

## 2. Is the object the record's object?

Display (3) and the sentence of §2.2: dyadic shells K ≤ |k|∞ < 2K, k = (u, v), "when v ≠ 0 and t₀ = −u/(3v) is in
[1/4, 1]", δ = min(β, K^(−1/3)), ‖βu²/(3v)‖ ≤ 2δ. Inequality by inequality against `Resonant`:
- shell: ↑K ≤ max |u| |v| (closed below) and max |u| |v| < 2↑K (open above), in ℤ: **same**. |k|∞ = max(|u|, |v|).
- v ≠ 0: **same**.
- vertex: 1/4 ≤ −u/(3v) ≤ 1, both closed, exact real division (casts at the leaves, per the printout): **same**.
- (3): ‖x‖ ≤ 2δ ⇔ ∃ z ∈ ℤ, |x − z| ≤ 2δ; closed; ties need no choice of nearest integer: **same**. The radius is
  2·min(β, 1/R), and 1/R = K^(−1/3) exactly because R is the real with R³ = K (unique; R ≥ 1 follows from
  R³ = K ≥ 1, so `hR` is redundant but harmless). The sign of x does not matter: the record writes the derivative as
  −βu²/(3v), and (3) as βu²/(3v).
- pair order: p.1 = u, p.2 = v, as in k = (u, v).
The phase, the 2π convention, the grid t = (j + ξ)/N, the shift and the normalisation of averages do not enter
these statements. The set depends on (K, β) only. The 2π convention enters only inside 278 (`wave`). **The finite
set in Lean is exactly the record's set.** Tested: brute force from the definition (exact rationals over the
whole square) equals my derived enumeration on 203 (K, β) cases, K = 1 to 20 (A1). Every set found is symmetric
under (u, v) ↦ (−u, −v).

## 3. Hypotheses, joint satisfiability, the record's parameters

The end statements carry `0 < K`, `1 ≤ R`, `R ^ 3 = ↑K`, `0 < β`, `β ≤ 1` (and for shell_bound/per_vertex the
membership hypothesis `∀ p ∈ S, Resonant K R β p.1 p.2` or `∀ u ∈ s, Resonant K R β u v`). They hold together:
K ≥ 1, R = K^(1/3), any β ∈ (0, 1]. The record meets them:
- K is a positive integer by §2.2's "1 ≤ K ≤ 2D" for shells of integer vectors (D = ⌈b^(m+γi)⌉ in §1). The Lean
  takes every positive integer, so the dyadic restriction is not needed.
- R is defined, not chosen. The record's K^(−1/3) is 1/R.
- β > 0: β = R_*/N with R_* = b^r > 0 and N > 0 (§1). β ≤ 1: "β ≤ b^(−5γi)" (§1, line 46 of `TRANSFER.md`).
  **The record never needs β > 1.**

## 4. Constants re-derived

- **Spacing** (`spacing`): X(u) − X(w) = β(u² − w²)/(3v) = β(w − u)(t(u) + t(w)), with t(u) = −u/(3v). This is an
  identity, valid for either sign of v; t ≥ 1/4 gives ≥ β(w − u)/2 when u ≤ w. Both points are in the same row (same
  v), so the vertex condition forces u to the sign opposite to v. The comparison is therefore within one sign, as
  the record's "fix a sign of u" requires.
- **Nine per witness** (`local_bound`): |X(u) − z|, |X(w) − z| ≤ 2β ⇒ β(w − u)/2 ≤ 4β ⇒ w − u ≤ 8 ⇒ at most 9 values.
  Room: for u ≠ w at the same v, t(u) ≠ t(w), so t(u) + t(w) > 1/2 strictly, and w − u = 8 is impossible. Eight
  per witness holds. My runs never exceed 8(8βK + 1) (0 of 765 cases).
- **Witnesses** (`spacing_bound`): every hit has a z with |X − z| ≤ 2δ ≤ 2β. Then |z| ≤ 2βK + 2β ≤ 4βK (K ≥ 1), so
  z ∈ [−⌊4βK⌋, ⌊4βK⌋]. That is 2⌊4βK⌋ + 1 ≤ 8βK + 1 witnesses and #row ≤ 9(8βK + 1), **for every β > 0** (only
  δ ≤ β is used). Checked exactly for every witness of every hit on the 104 shells of A2: |z| ≤ ⌊4βK⌋.
- **81R²** (`small_beta`): βR ≤ 1 ⇒ 72βR³ + 9 ≤ 72R² + 9R² = 81R² (R ≥ 1).
- **H** (`cutoff`): H = ⌊R/10⌋₊ for R ≥ 20. Then R/10 − 1 < H ≤ R/10, so H > 1 (H ≥ 2), R < 10H + 10 ≤ 20H, and
  2·min(β, 1/R) ≤ 2/R ≤ 1/(2H) ⇔ 4H ≤ R, true since H ≤ R/10. This is the record's H₀ = ⌊K^(1/3)/10⌋.
- **Curvature both ways** (`curvature`): L = 2β/(3|v|). Upper: LK ≤ 2 ⇔ βK ≤ 3|v|, from β ≤ 1 and K ≤ 3|v|.
  Lower: 3RLK ≥ 1 ⇔ 2βRK ≥ |v|, from βR ≥ 1 and |v| ≤ 2K. Both are used.
- **Roots** (`roots`): HL ≤ (R/10)(2/R³) = 1/(5R²) ≤ 1/R², and HL ≥ (R/20)·1/(3R⁴) = 1/(60R³) ≥ 1/(64R⁴). The lower
  bound uses only R ≤ 20H and R ≥ 1. Hence 1/(8R²) ≤ √(HL) ≤ 1/R.
- **Three terms** (`cost_bound`), with n = 4K + 1 samples and span M = 4K:
  (4K + 1)/H ≤ 100R², because 4K + 1 ≤ 4·20HR² + 20HR² (using 1 ≤ K = R³ ≤ 20HR²);
  8·4K·√(HL) ≤ 32R³/R = 32R²;
  36/√(HL) ≤ 36·8R² = 288R².
  Sum 420R², and (π²/4)·420 = 105π². In exact arithmetic at K = (10m)³ + s (s ∈ {−1, 0, 1}, m up to 10⁵), at
  β = 1 and at β just above K^(−1/3), for |v| ∈ {⌈K/3⌉, K, 2K − 1}, all 156 checks hold (C). The largest
  (sum of terms)/(420R²) is 0.2499, so 105 has a room of about 4.
- **Bounded shells**: 5K = 5R³ ≤ 100R² ⇔ R ≤ 20 (equality at K = 8000). **525** = 5·105, from the 4K + 1 ≤ 5K rows.
  The v that actually occur satisfy ⌈K/3⌉ ≤ |v| ≤ 2K − 1, so fewer than 10K/3 + 2 of them; 5K is coarse.
- **Scale remark** (room, not a defect): 105π²R² > 4K + 1 (the trivial row bound) for R up to about 259, and
  525π²R⁵ exceeds the trivial total (about 2.75K²) for K up to about 7·10⁹. No computation at reachable K can
  stress these constants. B's mutant "per-v exponent below 2" cannot fail there; it should be reported as room.

## 5. The rules of claim 279

- Both signs of v: the statements are over all v ∈ ℤ with v ≠ 0; `spacing` is a signed identity, and `curvature`
  uses |v|. **Met.**
- Closed vertex endpoints and equality in (3): ≤ throughout; hits at t = 1/4 (716) and t = 1 (908) and 570
  radius equalities occur in A2 and are counted. **Met.**
- β at and on both sides of K^(−1/3): both branches are closed at β = 1/R. Tested at β = K^(−1/3) exactly (11
  cubes) and at the two rationals bracketing it for every K of A3 and B. **Met.**
- K = 1: branch (iii). The set is {(1, −1), (−1, 1)} for every β. **Met.**
- Floor transition for H and the bounded shells: R ≤ 20 is trivial, R ≥ 20 uses H = ⌊R/10⌋₊ ≥ 2, and R = 20 lies in
  both. K = 7999 (R < 20: bounded only), 8000 (both), 8001 (H = 2) are checked in B and C. **Met.**
- Spacing within one sign, and multiplicity: the rows are finsets of distinct u, the sign is forced (above), and
  `cover` counts overlaps. **Met.**
- β kept in the range and in the spacing: |z| ≤ 4βK and gaps ≥ β/2. **Met.**
- Nearest-integer ties: `Near` is existential and the cover allows two witnesses. 756 ties in A2. **Met.**
- Fourier: H ≥ 1 (indeed ≥ 2), radius ≤ 1/(2H), the actual length (J = 2K covers |u| ≤ 2K − 1; n = 4K + 1,
  M = 4K), and the curvature comparison both ways. **Met.**
- Direct enumeration against grouped counts: done by my own code (A1, A2), and the floors at larger cutoffs (C).
  **Met.**
- Stop or narrow: no branch loses a power of K; there is no arithmetic restriction on K; the input 278 is not
  invalidated but **is not yet refereed or recorded** (Q9). No claim of §2.3, the transfer or conjecture status
  (`NOTES.md`, "Checks and limits"). **Met.**

## 6. The contributed controls (`check.py`, read, not run)

Reproduced with my own code, number by number, on the same 13 K × 8 β = 104 shells: **177,908 pairs, 756 ties, 570
radius equalities** (the three numbers stated in `NOTES.md`), plus left vertex 716, right vertex 908, lower edge
2816. Their "grouped" construction is reproduced by my derived enumeration (identical sets in A1, on a different
case list). I did not rerun their scale loop. My own exact scale checks (C, 156 cases, same seven-plus m values
and more) replace it; their counts "six transitions" and "184 Fourier scale tests" depend on how their loop is
built and are not reproduced. One remark on the script: `direct` uses Python's `round`, which rounds half to
even. The distance |x − round(x)| is still the distance to the nearest integer, also at a tie, so this is correct.

## 7. Differences from the recorded §2.2

- Constant: O(K^(5/3)) becomes 525π²K^(5/3); per v, K^(2/3) becomes 105π²K^(2/3); the small regime gives
  9(8βK + 1). **Explicit constant.**
- K: any positive integer, not only dyadic K ≤ 2D. **Wider.**
- β: all of (0, 1], where the record uses β ≤ b^(−5γi). **Wider.**
- Any finite subset of the set, not only the set itself. **Wider.**
- Small regime: valid for every β (the record states it for β ≤ K^(−1/3)); it is used only for R ≥ 20, β ≤ 1/R.
  **Wider.**
- Fourier regime: β ≥ K^(−1/3), where the record has β > K^(−1/3); equality also falls in the small regime.
  **Wider.**
- "Bounded K" is made explicit as K ≤ 8000, all β, with the trivial 5K ≤ 100R². **Explicit constant.**
- The majorant: the record's "constant times F_{H₀}/H₀" is replaced by 278's count with the lower bound 4H/π² of
  the kernel. Same H₀ and the full interval |u| ≤ 2K. Through 278, the term √(K/(H₀β)) is bounded by 288R² (true
  order R^(3/2) at β = 1/R), which is coarser but enough. **Explicit constant.**
- Not delivered here, and not claimed: §2.2's sentence that the derivative at the inflection is −βu²/(3v). That
  sentence concerns the phase (pull request 282's object). The record's "|u| ≍ K" is used only as K ≤ 3|v| and
  |v| ≤ 2K.
No difference is marked "error" or "narrower".

## 8. What the record may state

May state (once 278 is recorded): "For every integer K ≥ 1, R = K^(1/3) and 0 < β ≤ 1, the integer pairs (u, v)
with K ≤ max(|u|, |v|) < 2K, v ≠ 0, 1/4 ≤ −u/(3v) ≤ 1 and an integer within 2·min(β, K^(−1/3)) of βu²/(3v) number
at most 525π²K^(5/3), with at most 105π²K^(2/3) values of u for each v. This is the count ≪ K^(5/3) of C4.37 §2.2,
in Lean (pull request 280, on 278's `vertex_count`)." Must not state: the near-vertex estimates, the partition,
the sum over intervals or shells of §2.3, (1), (2), (5), any threshold in the base, the transfer estimate, or
anything on conjecture 4 (open). It also must not state that the constants are sharp or tested at their size.

## 9. Anything that should stop the recording

Nothing in 280 itself. The Fourier branch (`fourier_bound`, hence per_vertex, row_bound, shell_bound and
count_pairs) uses `Fejer.vertex_count` of 278, which is merged, not refereed by me and not recorded. **Record 280
only together with or after 278.**

## Points (a) to (d)

- **(a) The set**: see Q2. It is exactly the set, inequality by inequality, with radius 2δ and δ = min(β, 1/R),
  1/R = K^(−1/3).
- **(b) Regimes**: see Q4. Small: spacing over both signs of v, u of one sign forced, multiplicity by finsets, ties
  by the overlapping cover; 9(8βK + 1) is valid (8 suffices). Fourier: H = ⌊R/10⌋ ≥ 2, radius condition, J = 2K,
  curvature both ways, three terms ≤ 420R². Bounded R ≤ 20: trivial. No range of (K, β) with K ≥ 1, 0 < β ≤ 1 is
  left out: `le_total` twice gives a total cover. At β = 1/R both branches apply. K = 1, 7999, 8000 and 8001 are as
  in Q5. Exact counts (A3, 765 cases, K = 1 to 64 and 11 larger K up to 343, including the bracketing β): largest
  total/K^(5/3) = 11.27 (K = 343, β = 3/4), largest row/K^(2/3) = 5.36 (K = 216, β = 1), largest row/9(8βK + 1) =
  0.21. B (exact rows for 56 v each, K = 7999, 8000, 8001, 9261, β bracketing K^(−1/3), 1/10, 1): largest row
  2219 against 105π²R² ≈ 4.1·10⁵ to 4.6·10⁵; row/Fejér cost ≤ 0.038 wherever the Fourier branch applies.
- **(c) Sum over v**: the occupied v satisfy ⌈K/3⌉ ≤ |v| ≤ 2K − 1. The Lean covers with all 4K + 1 ≤ 5K values of
  [−2K, 2K], and 105 × 5 = 525.
- **(d) Against the record**: one constant for every K ≥ 1 and 0 < β ≤ 1, yes. The record needs no β > 1. K is
  dyadic in the record and any positive integer here.

## Statements of 278 and of C4.72 and C4.73 that 280 uses

The 280 files cite exactly one theorem of 278, **`Fejer.vertex_count`**, in `fourier_bound`, plus the definitions
`Near`, `vertex` and `cost`. They name nothing of C4.72 or C4.73 directly. `vertex_count` is applied with J = 2K
(0 < 2K), β > 0 (from β ≥ 1/R > 0), v ≠ 0 (from a member of the row; the empty row is handled first), H from
`cutoff` (0 < H), ρ = 2·min(β, 1/R) ≤ 1/(2H), and members with |u| ≤ 2K (`bounds`) and `Near ρ`. Every hypothesis
is discharged. Behind it, 278's `quadratic_count` applies C4.73's `second_derivative` with C = 1, μ = 2h|a| and
M = 2J ≥ max(1, n − 1). C4.73 in turn uses C4.72's `first_difference` and `wave`.
**If 278 were withdrawn**, the following would still stand: VSGeometry, VSCover, VSSmall (`spacing_bound`:
#row ≤ 9(8βK + 1) for all β; `small_beta`), VSScale and `cost_bound`, which need only the definitions `Near`,
`vertex` and `cost`. As counts, these give ≪ K^(5/3) for β ≤ K^(−1/3) and for K ≤ 8000, but for β > K^(−1/3)
only 9(8βK + 1) per row, which is O(K) at β = 1, a loss of K^(1/3). `fourier_bound`, `per_vertex`, `row_bound`,
`shell_bound` and `count_pairs` would fall. Without C4.72 and C4.73, `vertex_count` itself falls, with the same
consequence.

## The Lean files

There are six modules, 357 lines; 21 public theorems and 3 definitions (`center`, `Resonant`, `pairs`). Scan of
rule 5 (`#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`,
`native_decide`, `sorry`, `admit`, `axiom`, `opaque`): **no hit**. The imports are only `FJVertex` and the
modules' own chain. `reproduce.sh` (read, not run) compiles into a temporary directory. It uses `git archive` of
278's commit if `fejer/` is absent and `lake exe cache get` under `GET_CACHE=1`. It contains nothing beyond
compiling and printing, and nothing in the folder is addressed to a reader or agent. Lean not compiled by me.
The compile logs (`compile-2026-12-30c/logs/VS*.log`, `Check280.log`; the REPORT itself was not present when I
wrote this) show every VS module at exit 0 with warnings as errors, and all 21 theorems on [propext,
Classical.choice, Quot.sound]. The printed statements agree with my reading of every statement above.

## Not checked by me

Lean elaboration of the proof terms (left to the compile, which passed). The proofs of 278 and of C4.72 and
C4.73, which are cited, not refereed. Their statements were read from `Check278.log` and from
`compile-2026-12-30b/REPORT.md`.

## Rule breaches of my own

None. Python ran only on the M4 (one detached run, PID recorded, busy count 0 before the start, finished and
copied here), with nothing run on ivory. Nothing of mine is left running on the M4 or on ivory.
