# Pull request 296 (`contrib/lumen/stable-endpoint/`, claim 295): referee A

Verdicts written by 06:04 UTC, report finished 06:05 UTC on 2026-12-31 (clock from `date -u`). Method A: the notes and the six Lean modules read
line by line, each named statement set beside the recorded text (C4.37, `paired-heads/TRANSFER.md` §1 and §4), every
step re-derived by hand, small cases in exact rationals with my own program (`A/check_a.py`, output `A/check_a.out`,
about two seconds on ivory, niced). `A/FIRST.md` was written before any contributed proof was read. Lean not compiled
by me. Nothing was run on the M4 or eventeo.

## Verdict

**PROVED AS STATED, given `Lumen.Strips.fine` of pull request 294.** No error, gap or counterexample found; no
hypothesis that nothing satisfies; no difference from the recorded text that makes the record's sentence false.
Every end statement (`carry`, `failed_digit`, `unstable`, `covered`, `failure_prob`, `event_loss`,
`normalizer_lower`, `normalized_loss`, `small`, `uniform_loss`) is proved as stated. `normalized_loss` and
`uniform_loss` are the record's §4 last paragraph (the cost of the extra requirement divided by p_d, at i = d),
widened to an arbitrary event, with the constant 9π² and an explicit threshold. They are the stability clause of §1
only together with (1), which is not in Lean: the Lean compares the two left sides, never A_d^st/p_d with A_T/p_T.
**Size**: the bound of `normalized_loss` is below one for no admissible parameters at b ≤ 16^500 ≈ 10^602.06; the
threshold at η = 1, γ = 1/501 is ≈ 10^2560.58. The range begins at b ≥ 500,010, d ≥ 50,001.

## The compile (comparison)

`compile-2026-12-31/REPORT.md` did not exist when these verdicts were written (06:03 UTC); it appeared at 06:05 and its
296 section (16 theorems, standard axioms, `factors` without Classical.choice, "Against the notes: no difference")
agrees with this report in every line I compared. Its logs existed before:
`EPCarry` to `EPUniform` and `BSMode` to `BSRecord` exit 0 under warnings as errors; `logs/Check296.log` prints the
16 public theorems (my count of the sources: 16) and the definitions, each axiom list a subset of propext,
Classical.choice, Quot.sound (`factors`: propext, Quot.sound). **Every printed statement agrees with my reading of
the sources, hypothesis by hypothesis.** Scan of the brief's rule 5 over the six modules and the four of 294: no hit.

## 1. Proved as stated (A: by reading every line)

- `letter b k x` = ⌊b^(k+1)x⌋ − b⌊b^k x⌋; `agrees b d x y`: letters k < d equal. For x ∈ [0, 1] this is the textbook
  digit k + 1 with floors (24,096 exact cases, b-adic hits included; letter of 1 is 0 at every k).
- `crossed`/`carry` (sound): if ⌊b^k x⌋ ≠ ⌊b^k y⌋ for some k ≤ d and x ≤ y, then q = ⌊b^k x⌋ + 1 satisfies
  b^k x < q ≤ ⌊b^k y⌋ ≤ b^k y, and a = b^(d−k)q gives b^d x < a ≤ b^d y. If all floors j ≤ d agree, every letter
  k < d agrees (it uses floors k and k + 1 ≤ d), whence `carry` by contradiction. **Strict left**: q exceeds b^k x
  because it is floor + 1; **weak right**: b^k y may itself be the integer q (396 of my pairs have a = b^d y
  exactly; a strict right inequality would be false there). The converse holds for y < 1 (39,709 pairs); at y = 1
  it fails (letters read 1 as 0.000…), which no step uses.
- `to_strip`/`failed_digit` (sound): with B = b^m, R = b^(d−m), x′ = Rx, y′ = Ry: Bx′ = b^d x < a ≤ b^d y = By′, so
  0 < a/B − x′ ≤ y′ − x′ ≤ δ; subtracting ⌊x′⌋ gives |{x′} − (a − B⌊x′⌋)/B| ≤ δ, with a − B⌊x′⌋ any integer, B
  included: the wrap-around case (19,006 of my 87,372 changed pairs reach a − B⌊x′⌋ = B; all covered).
- `powers` (sound): 0 ≤ t ≤ u ≤ 1 gives u + t ≤ 2 and u² + ut + t² ≤ 3, so u² − t² ≤ 2(u − t) and u³ − t³ ≤
  3(u − t); the stated 4 holds with room (largest ratios seen 127/64 and 12097/4096).
- `scale` (re-derived): b^(−s) ≤ 1/4 ⟸ s ≥ 2 (s ≥ 2d ≥ 2γd ≥ 200, b² ≥ 4). The second: b^(d−m)·4·b^(−s) ≤
  b^(d−m+2−s) ≤ b^(−m−γd/2) ⟺ d + 2 + γd/2 ≤ s ⟸ s ≥ 2d and d ≥ 2 + γd/2, true since γ ≤ 1 and d ≥ γd ≥ 100
  (needs only d(1 − γ/2) ≥ 2; my check lists the failures at d ≤ 3, all outside the range).
- `unstable` (sound): t ∈ [1/2, 3/4) and b^(−s) ≤ 1/4 give 0 ≤ t ≤ u < 1 on the closed window; `powers` with
  η = b^(−s); square disagrees → first disjunct; square agrees and stability fails → cube disagrees → second.
  Both widths are 4Rb^(−s) ≤ ρ = b^(−m−γd/2) with m an arbitrary natural ≤ d. On 12,300 grid points (s = 2d, 2d + 1
  and d, m = 1, 2, signed and non-unit shifts, N = 33, 239/2, 257) every failure lies in the strip of width
  4Rb^(−s); 2,908 changes are in an earlier letter (carry across the prefix).
- `covered` (sound): m = `splitIndex c d` = ⌊cd⌋₊ ≤ d by `split_le` (0 ≤ c ≤ 1 from c > 0, 100γ < 1 − 4c);
  γ ≤ 1 (100γ < 1 − 4c < 1); γd ≥ 100 from ⌈100/γ⌉₊ ≤ d; `mem_window` (C4.76) gives 1/2 ≤ t < 3/4.
  `points (level b d c)` = (fract(b^(d−m)t²), fract(b^(d−m)t³)) with the same natural d − m: the failure set is
  inside `boundary` with B = b^m, δ = b^(−m−γd/2), exactly the arguments of `fine` at i = d.
- `failure_prob` (sound): N > 0 from N ≥ b^(…) > 0; #failures ≤ #boundary over the same denominator #window;
  `fine` at i = d (hypothesis i ≤ d by `le_rfl`, all others passed through unchanged).
- `restrict_event`/`event_loss` (sound): #A − #(A ∧ St) = #(A ∧ ¬St) ≤ #(¬St) = #failures, both chances over the
  one denominator #window; with an empty window every term is 0 (Lean's x/0 = 0). The record's sample is never
  empty: N ≥ b^((1−c+6γ)d) gives at least ⌊N/4⌋ ≥ 1 points.
- `factors`/`normalizer_lower` (sound): induction b^(k+1) = b·b^k ≤ 2(n − k)·2^k(n)_k with b ≤ 2(n − k) from
  4n ≥ 3b and 5(k+1) ≤ b (n − k ≥ 3b/4 − b/5 + 1 > b/2; n ≥ k, so natural subtraction is exact; omega).
  `Nat.descFactorial_succ` is (n − k)·(n)_k. k = 2d: d ≤ b/10 (natural division) ⟺ 10d ≤ b ⟹ 5k ≤ b; the
  boundary 5k = b is inside the induction. b^(2d) ≤ 4^d(n)_(2d), i.e. p_d ≥ 4^(−d) > 0 (33,752 exact triples,
  2 ≤ b ≤ 160; at 10d = b, n = ⌈3b/4⌉: 4^d·p_d = 2.24, 3.28, 204.9, 4552 for b = 10, 20, 100, 160: room).
- `normalized_loss` (re-derived): |X/p − Y/p| = |X − Y|/p ≤ 9π²b^(−γd/2)·4^d = 9π²(4/b^(γ/2))^d, using
  (b^(γ/2))^d = b^(γd/2) (rpow, b > 0).
- `small` (re-derived): b ≥ ⌈(4 + 36π²/η)^(2/γ)⌉ gives b^(γ/2) ≥ 4 + 36π²/η > 4; so (4/b^(γ/2))^d ≤ 4/b^(γ/2)
  (d ≥ 1) and 9π²·4/b^(γ/2) ≤ 36π²/(36π²/η) = η. `uniform_loss` = `normalized_loss` + `small` (d ≥ ⌈100/γ⌉₊ ≥ 1).

## 2. Is the object the record's object? Point (a), clause by clause

| Record (§1, §4) | Lean | Mark |
|---|---|---|
| "the first d fractional digits", floors at terminating expansions | `letter b k`, k < d (digits 1..d), floor | equal (every value in play: t² ∈ [1/4, 9/16), t³ ∈ [1/8, 27/64), u < 1) |
| "both d-digit strings unchanged" | `agrees` for t², u² AND t³, u³, all k < d | equal |
| "for all t′ ∈ [t, t + b^(−s)]" | `Set.Icc t (t + b^(−s))`, right endpoint included | equal |
| s ≥ 2d | real s with 2d ≤ s | wider (s need not be an integer) |
| A_d (jointly distinct and in Z: a predicate on t through its digits) | any `A : ℝ → Prop` | wider |
| grid t = (j + ξ)/N in I, 0 ≤ ξ < 1, real N > 0, the share of grid points | `window ξ N (1/2) (1/4)`, any real ξ, `chance` = count/#window, one denominator | equal (ξ wider) |
| p_d = (z_*)_(2d)/b^(2d), z_* ≥ 3b/4 | `normalizer b n d`, 3b ≤ 4n (⟺ n ≥ 3b/4) | equal with n = |Z|; wider (n not tied to Z, n > b allowed) |
| step at i = d: m = ⌊cd⌋, R_* = b^(d−m), ρ = b^(−m−γd/2) | `splitIndex c d`, `level b d c`, `fine` at i = d | equal |
| "within 4R_*b^(−s) ≤ ρ of a b^(−m) grid line in some coordinate" | `unstable`, `scale`, `covered` (union of the two closed strips) | equal |
| "change of each power at most 4b^(−s)" | `powers` (4; 2 and 3 suffice) | equal |
| "By §2.4 the probability is O(b^(−γd/2))" | `failure_prob`: ≤ 9π²b^(−γd/2) | explicit constant (absolute; the record allows c, γ) |
| "including when b^d exceeds the number of grid points" | no comparison of N with b^d anywhere | equal |
| "p_i ≥ 4^(−i)" (here at i = d) | `normalizer_lower` | equal (at i = d only) |
| "still o(1) after division by p_d" (b → ∞, uniform; constants may depend on c, γ) | `uniform_loss`: ≤ η for b ≥ `threshold γ η`, uniform in c, d, N, ξ, s, n, A | explicit threshold, depending on γ and η only |
| T fixed, T ≤ d ("for example T = ⌈100/γ⌉") | ⌈100/γ⌉₊ ≤ d | equal at the record's example T; narrower if a smaller T were chosen |
| the stable form of (1): |A_d^st/p_d − A_T/p_T| = o(1) | not stated | NOT in Lean (needs (1)) |

Nothing the record assumes is missing; nothing is assumed that the record's range does not give.

## 3. Hypotheses (as printed), consistency, and the record's parameters

`normalized_loss`: 2 ≤ b; 0 < c; 0 < γ; 100γ < min(c, 1 − 4c); ⌈100/γ⌉₊ ≤ d; d ≤ b/10 (ℕ); b^((1−c+6γ)d) ≤ N;
2d ≤ s; ∀ ξ; 3b ≤ 4n; ∀ A. `uniform_loss`: the same and 0 < η, `threshold γ η` ≤ b. Jointly satisfiable, e.g.
γ = 1/501, c = 1/5, d = 50,100, b ≥ 501,000 (for `uniform_loss` b ≥ 10^2561), N = b^d, s = 2d, n = b. The record
gives each: b large, 0 < c < 1/4, γ, 100γ < min(c, 1 − 4c), T ≤ d ≤ b/10, N ≥ b^((1−c+6γ)d), z_* ≥ 3b/4 (§1, the
statement); s ≥ 2d (§1, the extra requirement); i = d (§4). γ < 1/500 and d > 50,000 are forced, so b ≥ 500,010.

**Stronger than needed** (room, not errors): s ≥ 2d (the geometry needs s ≥ d + γd/2 + log_b 4 and s ≥ log_b 4);
γd ≥ 100 and γ ≤ 1 in `scale`/`unstable` (d(1 − γ/2) ≥ 2 suffices); 100γ < c and c > 0 in `covered` (only
0 ≤ c ≤ 1 and γ ≤ 1 used; the rest is needed by `fine`); the constant 4 in `powers` (2 and 3); the width: `fine`
uses Bδ = b^(−γd/2), a quarter of what 294's `by_scale` permits; 5k ≤ b with 3b ≤ 4n in `factors` (each factor
needs only n − j ≥ b/2); the threshold uses only d ≥ 1, while d ≥ ⌈100/γ⌉ would give
⌈(4·(9π²/η)^(γ/100))^(2/γ)⌉ ≈ 16^(1/γ)(9π²/η)^(1/50), ≈ 10^603.30 at γ = 1/501, η = 1. Weakened hypotheses
that do fail (exact): 2b ≤ 4n at (b, d, n) = (10, 1, 5); d ≤ b/4 with n = ⌈3b/4⌉ at (24, 6, 18).

## 4. Constants re-derived; point (f), the size

- 9π² is 294's; 4 (powers) and 4^d (normaliser) as above; 36π² = 9π²·4 in `small`.
- **Least base with the bound of `normalized_loss` below 1.** It needs 4/b^(γ/2) < 1, i.e. b > 16^(1/γ) > 16^500
  (γ < 1/500 is forced). At b ≤ 16^500 ≈ 10^602.0600 no admissible (c, γ, d) gives < 1. Just above, the best choice
  is γ → 1/500, d = ⌊b/10⌋: the bound is below 1 from b ≈ 16^500 + 44,868 (first order; relative error of the
  logarithm under 10^(−12)), i.e. at ≈ 10^602.06. At γ = 1/501: b > 16^501 ≈ 10^603.264 (d near b/10) and
  b ≳ 10^603.303 at the least d = 50,100.
- **`threshold γ η` at η = 1, γ = 1/501**: ⌈(4 + 36π²)^1002⌉ ≈ 10^2560.575 (in general ≈ 10^(5.1109/γ) at η = 1).
- Below those sizes the statement is true and is better than the trivial bound 1/p_d ≤ 4^d only by the factor
  9π²b^(−γd/2) (already ≤ 9π²·2^(−50) at the bottom of the range). `uniform_loss` is the record's "still o(1)
  after division by p_d" (b → ∞), uniform in every parameter except γ and η, threshold depending on γ, η only.

## 5. The rules of claim 295

| Rule | Met? |
|---|---|
| both powers, all shorter digit positions, floor convention, closed interval with right endpoint | met (`stable`, `agrees`, `letter`, `Set.Icc`) |
| arbitrary original events, no independence, no continuum measure | met (`A : ℝ → Prop`, counts only) |
| exact lattice hits, carry across a prefix, wraparound, s = 2d, signed shifts, noninteger N, b^d > sample count | met in the contributed controls; reproduced by my code (sections 2, 3, 5, 10) |
| probe a shortened s where containment can fail | met for the toy width (notes' witness reproduced); with the true width 4Rb^(−s) containment never fails (my section 5, s = d): what s ≥ 2d buys is 4Rb^(−s) ≤ ρ (`scale`) |
| falling factorial up to d = ⌊b/10⌋ | met, in Lean for every b |
| explicit condition for uniform decay | met (`threshold`), astronomically large |
| stop: failed containment / lost grid factor / vacuous uniform bound / extra separation in c, γ | none: one denominator throughout; the uniform bound is not vacuous (satisfiable, b ≥ 10^2561), only far out of reach; no condition beyond `fine`'s |
| scope: the difference of the two left sides, not (5) or (1) | respected by the notes |

## 6. The contributed controls (`check.py`, read, not run)

Reproduced with my own code, number by number: 192 windows (4 bases × 2 depths × 4 shifts × 3 N × 2 s), 168 with
b^d above the sample count, 61 square and 42 cube changes, 19 changes within the first d − 1 letters (both slots),
14,174 falling-factorial triples for 10 ≤ b ≤ 120; the witness b = d = 3, t = 142/239, s = d: digits 100 → 101 and
012 → 020, distances 26782/171363 and 1534246/13651919, both above 1/9. The three threshold controls (π² < 10) are
trivially true. Slip in `reproduce.sh` (read, not run): its last line runs `check.py` from the Mathlib directory it
has changed into, where no such file is; harmless. It offers `lake exe cache get` under `GET_CACHE` and extracts 294
with `git archive` if absent: not needed (merged). Nothing out of place.

## 7. Differences from the recorded text

Wider: any event A; any real ξ; real s; n not tied to Z. Explicit constant: 9π² (record O(·)); the threshold
(record "b sufficiently large", not effective). Narrower: only if the record's T were chosen below ⌈100/γ⌉.
Not covered: the stable form of (1) itself (error only if the record were to say that this is in Lean). No error.

## Dependence on 294 and on C4.72 to C4.81

Used from 294 (namespace `Lumen.Strips`): the definitions `closeTo`, `boundary`, `points`, `probability` and the
theorem `fine`, once, in `failure_prob`, at i = d with b ≥ 2, c > 0, γ > 0, 100γ < min(c, 1 − 4c), ⌈100/γ⌉₊ ≤ d,
d ≤ d, d ≤ b/10, N ≥ b^((1−c+6γ)d), any ξ. Used directly from the record: `splitIndex`, `level`, `split_le` (C4.80,
`FSBase`); `window`, `sample`, `mem_window` (C4.76, `NVGrid`, `NVWindow`); `torus`, `curve` (C4.81) through
`points`. Through `fine`: 294's `by_scale`, `strips`, `record_modes`, `counted`, `Lumen.Fejer.count` (C4.74) and
`equation_four` (C4.81, given `equation_two` of C4.80, given C4.79 down to C4.72).
**Without 294** (its definitions restated, a few lines): `letter`, `agrees`, `stable`, `crossed`, `carry`,
`to_strip`, `failed_digit`, `powers`, `scale`, `unstable`, `covered`, `restrict_event`, `factors`,
`normalizer_lower`, `small` stand; `failure_prob`, `event_loss`, `normalized_loss`, `uniform_loss` fall. (As files,
all six modules import `BSRecord` and would not build without it.)

## 8. What the record may state

"In Lean, given the fine strip estimate of pull request 294 (`Lumen.Strips.fine`) and through it C4.72 to C4.81:
for integers b ≥ 2, n with 4n ≥ 3b, reals c, γ > 0 with 100γ < min(c, 1 − 4c), ⌈100/γ⌉ ≤ d ≤ b/10, real
N ≥ b^((1−c+6γ)d), real s ≥ 2d, any shift and any event A on t, the grid probabilities of A and of A together with
the stability of the first d base-b digits of t² and of t³ on the closed [t, t + b^(−s)] differ, divided by
(n)_(2d)/b^(2d), by at most 9π²(4/b^(γ/2))^d, and by at most η once b ≥ ⌈(4 + 36π²/η)^(2/γ)⌉: the last paragraph
of C4.37 §4 with explicit constants; the range begins at b ≥ 500,010, the bound is below 1 only above
b ≈ 10^602, and the threshold at η = 1, γ = 1/501 is ≈ 10^2561."
It must not state: that the stable form of (1) is in Lean; that (1), (5), the transfer estimate or any threshold
of (1) is in Lean; anything at a reachable size; anything about conjecture 4, which stays OPEN.

## 9. Anything that should stop the recording

Nothing in 296 itself. Its two end statements stand on `fine` of 294, which is not refereed by me and not yet
recorded: record 296 only after 294 is, or say "given 294". The compile report agrees (clean compile, statements
as I read them).

## Not checked

Lean not compiled by me; the proofs of 294 (`fine` and below) not refereed; `check.py` and `reproduce.sh` not run.
Rule breaches of my own: none known. Nothing of mine runs on ivory, the M4 or eventeo.
