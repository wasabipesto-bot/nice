# Check B of pull request 296 (`contrib/lumen/stable-endpoint/`, claim 295)

Referee B, method B (foundations first, own exact programs, mutants). Lean not compiled by me. `FIRST.md` was written
from C4.37 §§1 to 4 and the statement alone before the contributed argument was read. Files: `pr296/B/`
(`FIRST.md`, `geom.py`, `mutants.py`, `repro.py`, `size.py` and their `.out`; all runs on the M4, all output copied
here). The other referee's files and the folders of 294, 298, 300 were not read.

## Verdict

**PROVED AS STATED, given `Lumen.Strips.fine` of pull request 294** (merged, not recorded, not refereed by me) and the
clean compile of `compile-2026-12-31/REPORT.md`. No error, no gap, no counterexample, no hypothesis that nothing
satisfies. Every end statement holds on every case computed, in exact rationals.

**It is not the record's stability clause; it is the half of it that §4's last paragraph proves.** The clause says
that (1) stays valid with A_d replaced by A_d^st (A_d AND both d-digit strings unchanged on [t, t + b^(−s)]). Since
|A_d^st/p_d − A_T/p_T| ≤ |A_d/p_d − A_T/p_T| + (A_d − A_d^st)/p_d, the clause = (1) + "the second term is o(1)".
`normalized_loss` and `uniform_loss` are exactly that second term, in a wider form (any event A). (1) is written, not
in Lean, so the stable form of (1) is not in Lean either.

**No content at a reachable size.** The range begins at b ≥ 500,010, d ≥ 50,001. The bound 9π²(4/b^(γ/2))^d is below
one for an admissible γ only from **b = 2^2000 + 44,867 ≈ 10^602.060** (and there only at d ≈ ⌊b/10⌋; at the least depth
d = 50,001 from 10^602.099). At γ = 1/501 it first drops below one at 2^2004 + 44,957 ≈ 10^603.264. **`threshold(1/501, 1)`
= ⌈(4 + 36π²)^1002⌉ ≈ 10^2560.575.**

Nothing in this pull request decides conjecture 4, which is OPEN.

## Q1. Each end statement: holds on every case computed?

My own derivation (FIRST.md §2) and the Lean argument agree step by step: letters differ ⇒ a floor ⌊b^k x⌋, k ≤ d,
differs ⇒ a = b^(d−k)(⌊b^k x⌋ + 1) with b^d x < a ≤ b^d y (`crossed`, `carry`); subtract B⌊Rx⌋ to get {Rx} within
R(y − x) of B^(−1)ℤ, a = B allowed (`to_strip`, `failed_digit`); 0 ≤ u^q − t^q ≤ 4(u − t) for 0 ≤ t ≤ u ≤ 1
(`powers`); b^(−s) ≤ 1/4 and b^(d−m)·4b^(−s) ≤ b^(−m−γd/2) (`scale`: exponent d − m + 2 − s ≤ −m − γd/2, from s ≥ 2d
and d − γd/2 ≥ d/2 ≥ 50 ≥ 2, using γ ≤ 1, γd ≥ 100, 4 ≤ b²: re-derived); case split on which power fails
(`unstable`). My route took ⌊b^d x⌋ directly; the Lean finds the first differing floor; same content.

Own programs, all Fraction arithmetic (digits by floors of exact rationals; no floats anywhere; `size.py` in Decimal
at 900 digits, see Q4):
- **Exact criterion** (mine): for 0 ≤ t and (t+h)^q < 1, the q-string changes somewhere on the closed [t, t + h] iff
  ⌊b^d (t+h)^q⌋ ≠ ⌊b^d t^q⌋ iff an integer a has b^d t^q < a ≤ b^d (t+h)^q (monotone power + letters = digits of
  ⌊b^d x⌋ on [0,1)). Checked against the Lean `letter` at the right endpoint on every point: 0 mismatches; interior
  points t + kh/8 (k = 1, 2, 3, 5) never changed without the endpoint changing: 0.
- **`unstable` / `covered`** (`geom.py`): b ∈ {2,3,4,5,7,9,10}, d ∈ {1,...,4} (b^d ≤ 20,000), every m ∈ [0, d],
  s ∈ {2d, 2d + 1} and the real s = 2d + 1/2 for b ∈ {4, 9} (b^(−s) rational there), shifts ξ ∈ {0, 1/3, −2/3, 7/2, −5},
  N ∈ {3, 37, 239/2, 1000, 4097/3}: **1600 windows, 201,984 points, 878 windows with b^d > #sample, 128 empty
  samples; 14,360 square and 13,849 cube failures (3146 both); 3235 failures first differ in a letter k < d − 1
  (carry across a prefix); 30,931 failure coordinates whose nearest lattice point is a = B (wrap-around).
  Containment of every failing coordinate in the strip of width 4Rh: 0 failures**; in the toy strip of width
  b^(−m−g) (g the largest integer with b^(s−d−g) ≥ 4, the analogue of ρ): 0 failures. Largest distance/(Rh) seen:
  1.506 (squares), 1.742 (cubes), against the constant 4.
- **Exact right-endpoint hits** (`mutants.py` M2): 663 constructed t = r − b^(−2d) with r^q·b^d an integer, t ∈ I,
  b ∈ {2,...,7, 10}, d ≤ 6: all unstable on the closed window, all in the strip; e.g. b = 2, d = 4, t = 191/256.
- **`event_loss`** (restricted to the counting step, `restrict_event`): for six events per window (all, failures,
  stable, every other point, t < 5/8, and the record's A_d: the 2d letters pairwise distinct and in Z, |Z| = ⌈3b/4⌉):
  |#A − #(A ∧ stable)| ≤ #failures in every window, with equality for A = failures; same denominator #sample.
- **`normalizer_lower` / `factors`**: b^k ≤ 2^k(n)_k for all 2 ≤ b ≤ 400, 0 ≤ k ≤ ⌊b/5⌋, ⌈3b/4⌉ ≤ n ≤ b + 5
  (1,174,274 cases) and 4^d(n)_(2d) ≥ b^(2d) for d ≤ ⌊b/10⌋ (592,674 cases): 0 failures; the boundary 5k = b at the
  least n = ⌈3b/4⌉ for every b ≤ 2000: 0 failures. Exact integers.
- **`normalized_loss`, `uniform_loss`**: the step from `event_loss` is division by p_d ≥ 4^(−d) > 0 and
  9π² b^(−γd/2)·4^d = 9π²(4/b^(γ/2))^d; `small`: b ≥ (4 + 36π²/η)^(2/γ) gives b^(γ/2) ≥ 4 + 36π²/η, so 4/b^(γ/2) ≤ 1,
  the d-th power is at most the first (d ≥ 1), and 36π²/b^(γ/2) ≤ η. Re-derived; the probability bound itself is
  `fine` of 294 and cannot be evaluated at its sizes.

**What the toy replacement leaves untested:** the strip probability (294's `fine`) at any size; the actual width
ρ = b^(−m−γd/2) with γd ≥ 100 (only the exponent inequality of `scale` is checked, by hand, above); Fourier
cancellation. Containment is pointwise, so the toy tests it fully for the sizes enumerated.

## Q2. Is the object the record's object?

- **Digits** (§1: "first i fractional digits … floors at terminating expansions"): `letter b k x` = ⌊b^(k+1)x⌋ −
  b⌊b^k x⌋ is the (k+1)-th digit with the terminating expansion. Values occurring: t² ∈ [1/4, 9/16), t³ ∈ [1/8, 27/64)
  and u < t + 1/4 < 1, so u^q < 1 always; the value 1 (whose letters equal those of 0) never occurs in the range.
- **Window**: `Set.Icc t (t + b^(−s))`, closed, right endpoint included; s real. **Both powers, all d letters.**
- **Sample and denominator**: `window ξ N (1/2) (1/4)` = j with (j+ξ)/N ∈ [1/2, 3/4) (by `mem_window`, N > 0);
  `chance` = count over the whole sample's count, same denominator on both sides. Empty sample impossible under the
  hypotheses (N ≥ b^((1−c+6γ)d) with (1−c+6γ)d > 37,000).
- **Strip**: failures ⊆ `boundary` with exactly the arguments of `fine` at i = d: R = `level b d c` = b^(d−⌊cd⌋)
  (natural subtraction in a natural power, = R_* at i = d), B = b^m, δ = b^(−m−γd/2) = ρ; `fine` is applied with
  i = d (`le_rfl`), so its hypotheses are those of `equation_two` at i = d.
- **Normaliser**: (n)_(2d)/b^(2d) = p_d with n = z_*; 3b ≤ 4n is z_* ≥ 3b/4.
- **Event**: the record's A_d is a predicate in t alone once Z is fixed, so it is an instance of A : ℝ → Prop.

## Q3. Hypotheses, as Lean prints them, and the record's parameters

`normalized_loss`: 2 ≤ b; 0 < c; 0 < γ; 100γ < min c (1 − 4c); ⌈100/γ⌉₊ ≤ d; d ≤ b/10 (natural division);
b^((1−c+6γ)d) ≤ N; 2d ≤ s; ∀ ξ; 3b ≤ 4n; ∀ A. `uniform_loss` adds 0 < η and `threshold γ η` ≤ b. Jointly
satisfiable (e.g. c = 1/5, γ = 1/501, d = 50,100, b = 10^2561, N = b^d, s = 2d, n = b, any η ≥ 1). The record meets
them: c, γ from §1 ("Fix 0 < c < 1/4 and γ > 0 such that 100γ < min(c, 1−4c)"); T ≤ d ≤ b/10 with "Take for example
T = ⌈100/γ⌉" (Lean needs d ≥ ⌈100/γ⌉: a T below ⌈100/γ⌉ is not covered; the record's own choice is); N from §1's
display; s ≥ 2d from the clause; z_* ≥ 3b/4 from §1; "b sufficiently large" becomes b ≥ `threshold γ η`.
`covered` needs less: no condition on N beyond N > 0 and none on d ≤ b/10.

## Q4. Constants and mutants (exact; each mutant must fail)

| Mutant | Result |
|---|---|
| s = d (b = d = 3, t = 142/239, m = 1, toy width 1/9) | FAILS as the notes say: square 100 → 101, cube 012 → 020; distances 26782/171363 ≈ 0.1563 and 1534246/13651919 ≈ 0.1124 > 1/9 |
| s = d, s = 2d − 1, toy width fixed at its s = 2d value | FAIL at toy sizes: s = d in 15 of 18 (b, d) settings (e.g. b = 10, d = 4: 9945 of 10,000 failures outside); s = 2d − 1 in 11 of 18 (first b = 4, d = 2, t = 42/65); s = 2d: 0. At the record's sizes s = 2d − 1 is ROOM (s ≥ (1 + γ/2)d + log_b 4 suffices) |
| right endpoint excluded | FAILS: all 663 exact hits are stable on [t, t + h) and unstable on the closed window (e.g. b = 2, d = 4, t = 191/256: letters 1000 → 1001 at u = 3/4) |
| a ≤ b^d y made strict in `carry` | FAILS on the same 663 cases (no integer strictly between) |
| one power only | FAILS: 4 cube-only failures with the square coordinate outside the strip (first b = 4, d = 3, t = 180/257) and 6 square-only with the cube outside: the union is needed |
| letters k < d − 1 | Cannot fail as an inequality (fewer failures): ROOM, but it is not the record's event: it calls stable some depth-d failures (b = 10, d = 3: 2 of 2; b = 3, d = 3: 1 of 2) |
| t allowed up to 1 (u > 1) | Cannot fail: containment in 4Rh held in 6 settings with t ∈ [3/4, 1], u^q ≥ 1 in up to 500 slots: ROOM (t < 3/4 only serves u ≤ 1 for `powers`) |
| constant 4 in `powers` → 3 | Cannot fail (u² + ut + t² ≤ 3 on [0,1]; grid maximum 29701/10000): ROOM |
| constant 4 → 2 | FAILS in `powers`: t = 9/10, u = 1, u³ − t³ = 271/1000 > 1/5. End to end on I never: largest ratio 1.742 (ROOM there) |
| 3b ≤ 4n → 2b ≤ 4n | FAILS: b = 10, n = 5, d = 1: p_1 = 1/5 < 1/4 |
| d ≤ b/10 → d ≤ b/4 | FAILS: first at b = 24, n = 18, d = 6. Room for 5k ≤ b in `factors`: at n = 3b/4 the bound holds to k = 464 at b = 1000 (k ≤ 200 required) |
| threshold exponent 1/γ | FAILS in `small` (d = 1): γ = 1, η = 1, b = 360: 36π²/√360 > 1 (exact, π² ∈ [9.8696, 9.8697]); also as a bound in `uniform_loss` for large η (η = 10^6: 4/b^(γ/2) ≈ 2). For η ≤ 1 and d ≥ 50,001 ROOM |
| closeTo without a = B (no wrap) | FAILS: 16,169 failing coordinates in `geom.py` (m = 0 included) |

Size (`size.py`; Decimal ln is correctly rounded, π by Machin with guard digits; the margins decided are ≥ 1.5·10^(−5),
rounding error below 10^(−790)): admissible γ is exactly 0 < γ < 1/500 (max over c of min(c, 1−4c) is 1/5); for
b ≤ 2^2000 every admissible γ gives 4/b^(γ/2) > 1, so the bound exceeds 9π² > 1; the least b with the bound below
one is 2^2000 + 44,867 (γ → 1/500, d = ⌊b/10⌋; ln(1/bound) changes sign between K = 44,866 and 44,867); at γ = 1/501
it is 2^2004 + 44,957 (at d = 50,100 there the bound still exceeds one). threshold(1/501, 1): log10 = 2560.575; at
that b the bound is 10^(−97,863.6). Below 2^2000 the statement is true and weaker than the trivial bound
|·| ≤ 1/p_d ≤ 4^d by the factor 9π²b^(−γd/2) only.

## Q5. The rules of the claim (issue 295)

- Both powers and all shorter positions: met. Floor convention: met. Closed interval with right endpoint: met
  (mutant M2 fails without it).
- Arbitrary original events, no independence or continuum measure: met (A : ℝ → Prop, counts only).
- Exact lattice hits (663 right-endpoint hits), carry across a prefix (3235), wraparound (30,931; 9/13 example),
  s = 2d (every window), signed shifts (−2/3, −5), non-integer N (239/2, 4097/3), b^d > #sample (878 windows): all
  checked, all met.
- Shortened s probed: containment fails at s = d and s = 2d − 1 at toy sizes; met.
- Falling factorial to d = ⌊b/10⌋: met (b ≤ 400 full, boundary to 2000). Explicit condition for uniform decay: met
  (`threshold γ η`, depends on γ and η only).
- Stop rules: no failed containment; no lost grid factor (same denominator throughout); the uniform bound is not
  vacuous (hypotheses satisfiable) but has content only above 10^602; no extra separation in c and γ beyond the
  record's 100γ < min(c, 1 − 4c). Scope (the difference of the two left sides, not (5), not (1)): respected.

## Q6. The contributed controls (`check.py`, read, not run)

Reproduced with my own code (`repro.py`, parameters as the notes state them): 192 windows, 168 with b^d > #sample,
61 square and 42 cube changes, 19 changes within the first d − 1 letters, 0 outside the toy strip; 14,174
falling-factorial cases; b = 2, d = 4, t = 3/4 − 1/256: 2^4(t + h)² = 9, letters 1000 → 1001, unchanged on the open
window; b = 3, d = 3, t = 9/13: {9t³} = 2167/2197, distance 30/2197 to 3 = B (wrap), cube letters 022 → 100. The
shortened witness 142/239: reproduced (Q4). The three threshold checks with π² < 10 (360/(4 + 360/η) < η): not run
separately; the threshold was evaluated exactly in `size.py` instead. All numbers agree.

## Q7. Differences from the recorded text

- The statement is the second term of the clause, not the clause (the clause needs (1)): **narrower**.
- Any predicate A, any n with 3b ≤ 4n (n > b allowed), any real ξ (record 0 ≤ ξ < 1), real s: **wider**.
- d ≥ ⌈100/γ⌉ in place of "d ≥ T for a fixed T": **narrower** in general, equal at the record's example T.
- 9π² in place of "O(·)" and ⌈(4 + 36π²/η)^(2/γ)⌉ in place of "o(1) for b sufficiently large", uniform in d, N, ξ,
  n, A, s and c: **explicit constant**. No error found.

## Q8. What the record may state, and what it must not

May state (once 294 is recorded, or with "given pull request 294"): *In Lean (pull request 296, issue 295): for
integers b ≥ 2, n with 3b ≤ 4n, reals c, γ > 0 with 100γ < min(c, 1 − 4c), ⌈100/γ⌉ ≤ d ≤ b/10, N ≥ b^((1−c+6γ)d),
real s ≥ 2d, any shift and any event A on t, |Pr(A) − Pr(A and both d-digit strings of t², t³ unchanged on the
closed [t, t + b^(−s)])|/p_d ≤ 9π²(4/b^(γ/2))^d with p_d = (n)_(2d)/b^(2d), and this is at most η for
b ≥ ⌈(4 + 36π²/η)^(2/γ)⌉; given `fine` of pull request 294; the cost of the stability requirement in C4.37 §1 and the
last paragraph of §4, not (1); the bound is below one only from b > 2^2000 ≈ 1.15·10^602; nothing about conjecture 4.*
Must not state: that the stability clause, the stable form of (1), (1), (5) or the transfer is in Lean; any
content at a reachable size; any threshold of (1).

## Q9. Anything that should stop the recording

Nothing in 296 itself. `failure_prob`, `event_loss`, `normalized_loss` and `uniform_loss` rest on `Lumen.Strips.fine`
of 294, which is not recorded: record 296 only after 294, or explicitly "given 294".

## Dependence on 294 and on C4.72 to C4.81

- **From 294**: the definitions `closeTo` (∃ a ∈ ℤ, |x − a/B| ≤ δ), `boundary` (union of the two coordinates),
  `points` (torus(curve R t)); the theorem `fine` at i = d with hypotheses 2 ≤ b, 0 < c, 0 < γ, the gap,
  ⌈100/γ⌉ ≤ d, d ≤ d, d ≤ b/10, N ≥ b^((1−c+6γ)d) (its conclusion unfolds `probability` = #boundary/#window).
- **From C4.72 to C4.81 directly**: `NearVertex.window`, `NearVertex.sample`, `mem_window` (C4.76);
  `Saving.splitIndex`, `Saving.level`, `Saving.split_le` (C4.80, used with 0 ≤ c ≤ 1 from the gap); `PolyTest.torus`,
  `PolyTest.curve` (C4.81, inside `points`). Indirectly, through `fine`: whatever 294 uses (by its own account
  `record_modes` from `equation_four` of C4.81 given `equation_two` of C4.80, and `Fejer.count` of C4.74).
- **If 294 were withdrawn**, these stand (they use 294's definitions only, which are one line each): `crossed`,
  `carry`, `to_strip`, `failed_digit`, `powers`, `scale`, `unstable`, `covered`, `restrict_event`, `factors`,
  `normalizer_lower`, `small`. These fall: `failure_prob`, `event_loss`, `normalized_loss`, `uniform_loss` (they
  would stand again with any strip bound of the same form).

## Hypotheses stronger than needed

s ≥ 2d (s ≥ (1 + γ/2)d + log_b 4 suffices); γ ≤ 1 and γd ≥ 100 in `scale` (d(1 − γ/2) ≥ 2 with b ≥ 2 suffices);
the constant 4 (3 on [0,1], below 2 on I); t < 3/4 (only u ≤ 1 is used; containment held for t up to 1); 5k ≤ b in
`factors` (holds to k ≈ 0.46b); d ≤ b/10 in `normalizer_lower` (fails only near d = b/4); N ≥ b^((1−c+6γ)d),
d ≤ b/10 and the gap are needed only by `fine`; the threshold exponent 2/γ (1/γ would do for η ≤ 1).

## Lean files

Read in full (six modules, 303 lines). Scan for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`,
`extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`: no hit. Lean not compiled by
me. The compile report (read after `FIRST.md` was written): exit 0, no warnings, standard axioms (`factors` without
`Classical.choice`). The statements printed in `Check296.log` for `letter`, `agrees`, `stable`, `chance`,
`normalizer`, `threshold`, `carry`, `failed_digit`, `unstable`, `covered`, `event_loss`, `normalizer_lower`,
`normalized_loss` and `uniform_loss` are the ones I read in the sources and match FIRST.md's reading in every clause
(closed window, both powers, all d letters, floors, same denominator, arbitrary A, 3b ≤ 4n), with the one difference
recorded there: the Lean states the difference term only, not the clause. The report's ordinary-mathematics lines
agree with mine.

## Rule breaches

None. Nothing ran on ivory beyond file handling; one computing process at a time on the M4 after a busy count of 0
each time; no contributed script run; no other referee's file read.
