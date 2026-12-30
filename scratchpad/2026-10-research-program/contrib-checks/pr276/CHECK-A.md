# Pull request 276 (`second-derivative`, claim 275): check A

Referee A, method A (the Lean sources and the notes read line by line, each statement set beside the recorded
sentence, every constant and counting step recomputed by hand and in exact arithmetic). Lean not compiled by me.
Written 2026-12-30, report finished after 12:13 UTC (`date -u`). Working copy `contrib/lumen/second-derivative/`
(seven modules, 512 lines; notes 142; `check.py` 109 and `reproduce.sh` 54 read, not run). `FIRST.md` in `A/` was
written before the proofs were read. Conjecture 4 is OPEN; nothing here bears on it.

## Verdict

**PROVED AS STATED**, given pull request 274 (its `first_difference` above all; 274 is merged, not refereed by me,
not recorded). No error, no gap, no counterexample, no hypothesis that the record's use cannot meet. Every one of the
24 theorems is proved by the step the notes name; I re-derived each step and its constant. The differences from the
record (below) are all in the direction of a stronger or more explicit statement, except that the record's two
asymptotic conditions of §2.3 become three finite inequalities that a piece of the record meets for large b.

The compile report (`compile-2026-12-30b/REPORT.md`, present when this was written) and its log `Check276.log`
print the statements exactly as I read them in the sources (all 24 theorems and 6 definitions compared; same index
ranges `Gaps (n−1)`, `Span (n−1)`, `between r 1 n` = (r, r + n − 1)); all modules exit 0, axioms only propext,
Classical.choice, Quot.sound. My rule-5 scan of the seven files (and of the seven of 274): no hit. Nothing in the
contribution addresses a reader or an agent; `reproduce.sh` offers `git archive` and `lake exe cache get` (not run).

## Point by point

**(a) The record and the Lean, side by side.**
- Record §2.1, second paragraph: phase with μ ≤ |φ''| ≤ Cμ "throughout a length M interval", M ≥ 1: sum
  O_C(M√μ + 1/√μ). Lean `second_derivative`: samples F(r + j), j < n, r real; F continuous on [r, r + m]
  (m = max(n − 1, 0)), F′ = g and g′ = h on (r, r + m), μ ≤ |h| ≤ Cμ there, μ > 0, C ≥ 1, M ≥ 1 and m ≤ M (`hM`,
  `hn`): |Σ| ≤ 4CM√μ + 9/√μ. Carries the record's sentence with O_C made explicit (linear in C); its hypotheses
  are implied by the record's on any interval containing the samples (m ≤ M is "length M"). The sketch's pieces are
  `discrete`/`variation` (floors, three pieces, last term) and `diameter` (V = MCμ).
- Record §2.3, first paragraph: on a piece where the second derivative in j is ≫ Λa/N² with constant sign and the
  variation of the j-derivative is O(βKw) = o(1), the unnormalised sum is O(N/√(Λa)), 0 < a ≤ 1, Λ = R_*K, with
  √Λ/N = o(1). Lean `grid_sum`: R, N, B > 0, k, u, v integers, ξ real, t_j = (k + j + ξ)/N, f_j = R(ut_j² + vt_j³);
  B ≤ |2u + 6vt| ≤ U on the open span of the samples; RB/N² ≤ 1/4, (n − 1)/N ≤ w, (R/N)wU ≤ 1: |S| ≤ 13N/√(RB).
  With R = R_*, B = cKa: 13N/√(RB) = (13/√c)·N/√(Λa). Phase: k·z(t) = u(R_*t² mod 1) + v(R_*t³ mod 1) ≡ R_*(ut² + vt³)
  mod 1 for integer u, v, so e(k·z(t)) = `wave (phase R u v t)` (wave x = exp(2πix)).

**(b) The discrete bound** (`SDSpacing`, `SDBands`, `SDDiscrete`), derived by hand:
- `across`/`separated`: summing μ ≤ d_{l+1} − d_l over i ≤ l < j (each l + 1 ≤ j < n) gives (j − i)μ ≤ ±(d_j − d_i),
  one fixed sign. `narrow`: a set s of indices < n with d in [x, x + δ] lies in [min s, max s], so
  #s ≤ max − min + 1 and (max − min)μ ≤ δ: **#s ≤ 1 + δ/μ**. Sound; the empty set gives 0 ≤ 1 + δ/μ.
- `band` (δ = √μ, so δ/μ = 1/δ): fibre a = {j < n : ⌊d_j⌋ = a}, i.e. a ≤ d_j < a + 1 (`Int.floor_eq_iff`; negative
  d included). Lower piece d < a + δ, upper piece (among the rest) d > a + 1 − δ, middle a + δ ≤ d ≤ a + 1 − δ:
  a partition of the fibre, **strict outer inequalities, both boundary equalities in the middle**; the middle's
  defining iff in `middle` is equivalent to membership (a + δ ≤ d ⇒ a ≤ d; d ≤ a + 1 − δ ⇒ d < a + 1, as δ > 0). At
  δ = 1/2: lower [a, a + 1/2), middle {a + 1/2}, upper (a + 1/2, a + 1): still a partition. Each outer piece lies in
  a window of width δ ([a, a + δ] and [a + 1 − δ, a + 1]) so costs ≤ 1 + 1/δ (via `simple`).
- `middle`: by `ordered` the d_j are weakly monotone on j < n, so the middle set equals Icc l r (every j between two
  middle indices has d between theirs). **The sum over f_l … f_r is fed to `KL.first_difference` with n' = r + 1 − l
  and f' = f(l + ·): it uses the differences d_l, …, d_{r−1} (j + 1 < n'), all of which are middle indices, so all
  in [a + δ, a + 1 − δ]; d_r is in the strip but not used; monotonicity is asked for j + 2 < n', i.e. pairs
  (d_{l+j}, d_{l+j+1}) with l + j + 1 ≤ r < n, supplied by `ordered`.** Bound q(δ/2) ≤ 2/(πδ) ≤ 1/δ (π ≥ 2). A
  single middle index costs 1 = q(1/4) at δ = 1/2 (equality, harmless).
- Fibre total 2(1 + 1/δ) + 1/δ = 2 + 3/δ ≤ 4/δ ⇔ δ ≤ 1/2 ⇔ μ ≤ 1/4 (equality at δ = 1/2). Exact.
- `floors`: the attained floors lie in [⌊d_x⌋, ⌊d_y⌋] for preimages x, y of min and max floor; ⌊d_y⌋ − ⌊d_x⌋ <
  d_y − (d_x − 1) ≤ V + 1, so the count ⌊d_y⌋ − ⌊d_x⌋ + 1 < V + 2. Only attained floors are counted (the image), so
  jumps over empty fibres cost nothing. Empty image: 0 ≤ V + 2.
- `charged`: `sum_fiberwise_of_maps_to` over the image: every j < n′ in exactly one fibre, each once. `discrete`:
  `sum_range_succ` splits off f_{n−1}, cost 1; the rest is `charged` at length n − 1 with `Gaps (n−1)` (second
  differences for j + 1 < n − 1, i.e. every consecutive pair of the n − 1 increments) and `Span (n−1)`.
  **Every term once; the last term once; |S| ≤ 1 + (V + 2)·4/√μ.**
- n = 0: empty sum ≤ 1 + …; n = 1: one term, `charged` on range 0 (empty image), bound 1; n = 2: one increment,
  `Gaps 1` vacuous, `Span 1` is d_0 − d_0 ≤ V, one fibre ≤ 4/δ plus the last term. All covered by the statements.

**(c) The derivative form** (`SDMean`, `SDVariation`).
- `fixed_sign`: h is a derivative on the open interval (r, r + m), so its image is order-connected (Darboux,
  `Set.OrdConnected.image_hasDerivWithinAt`); |h| ≥ μ > 0 excludes 0, so one sign. Sound (h need not be continuous).
- `step_value` at x = r + j, needing x + 2 ≤ r + (n − 1), i.e. j + 2 < n (the range of `Gaps (n−1)`): φ(z) =
  F(z + 1) − F(z) is continuous on [x, x + 1] (needs F on [x, x + 2] ⊆ [r, r + m]) and differentiable at every
  z ∈ (x, x + 1) since z, z + 1 ∈ (r, r + m); MVT gives **one** interior z with φ(x + 1) − φ(x) = d_{j+1} − d_j =
  g(z + 1) − g(z); `secant` on [z, z + 1] ⊆ (r, r + m) gives a t with g(z + 1) − g(z) = 1·h(t). Gap ≥ μ with
  constant one, sign from `fixed_sign`. No point outside (r, r + m), no sample beyond F(r + n − 1).
- Why separate mean value points would not do: d_j = g(ξ_j), d_{j+1} = g(ξ_{j+1}) with ξ_j ∈ (x, x + 1),
  ξ_{j+1} ∈ (x + 1, x + 2) give d_{j+1} − d_j = h(τ)(ξ_{j+1} − ξ_j), and ξ_{j+1} − ξ_j ∈ (0, 2) has no lower bound;
  the moving unit difference fixes the separation at exactly 1. For the diameter (`derivative_span`, an upper
  bound g(x) − g(y) ≤ V) separate points from `KL.sample_slope` (h = 1, hj: i + 1 < n from i < n − 1) suffice.
- `variation` = `discrete` ∘ (`derivative_gaps`, `derivative_span`). Sound.

**(d) The test** (`SDTest`). `diameter`: for x < y in (r, r + m), g(y) − g(x) = (y − x)h(t), y − x < m ≤ M, so
|g(y) − g(x)| ≤ M·Cμ. μ ≤ 1/4: 1 + (MCμ + 2)·4/√μ = 1 + 4CM√μ + 8/√μ ≤ 4CM√μ + 9/√μ since 1 ≤ 2 ≤ 1/√μ.
μ > 1/4: |S| ≤ n ≤ m + 1 ≤ M + 1 ≤ 2M ≤ 2CM ≤ 4CM√μ (√μ ≥ 1/2), plus 9/√μ ≥ 0. Both regimes exact. The record's
cutoff 1/16 (trivial bound above it) becomes 1/4; for 1/16 ≤ μ ≤ 1/4 the Lean uses the band argument instead of the
trivial bound. Either is valid; only the constants differ. `small_span`: 1 + 3·4/√μ ≤ 13/√μ (√μ ≤ 1).

**(e) The grid** (`SDGrid`). With t = (x + ξ)/N: F(x) = R(ut² + vt³) has F′(x) = (R/N)(2ut + 3vt²) =
`speed (R/N) u v t` and F″(x) = (R/N²)(2u + 6vt) (chain rule with dt/dx = 1/N; checked in the source). μ = RB/N²;
|h| ≥ μ from B ≤ |bend| through `grid_mem` ((k, k + n − 1) maps into `spanGrid`, the open t-interval). Speed
difference (`speed_diff`): (R/N)(t₁ − t₂)·bend((t₁ + t₂)/2), midpoint in the span, |t₁ − t₂| < (n − 1)/N ≤ w, so
≤ (R/N)wU ≤ 1: V = 1, `small_span` gives 13/√(RB/N²) = 13N/√(RB) (√(N²) = N, N > 0). n ≤ 1: span empty, all
hypotheses vacuous, |S| ≤ 1 ≤ 13N/√(RB) since RB/N² ≤ 1/4. Sound.
- **The three finite hypotheses against a piece of the record, for large b** (record §1: m = ⌊ci⌋, r = i − m,
  R_* = b^r, β = R_*/N ≤ b^(−5γi), K ≤ 2D = 2⌈b^(m+γi)⌉, w ≍ b^(−m−3γi), N ≥ b^((1−c+6γ)d) ≥ b^((1−c+6γ)i); grid
  points t ∈ I = [1/2, 3/4)):
  - U = 13K suffices: |u|, |v| < 2K and t < 3/4 give |2u + 6vt| < 4K + 9K.
  - (R/N)wU = β·w·13K ≪ b^(−5γi)·b^(−m−3γi)·b^(m+γi) = b^(−7γi) → 0, so ≤ 1 for large b (γi ≥ γT ≥ 100).
  - RB/N² ≤ cΛ/N² (B = cKa, a ≤ 1) and Λ/N² ≤ 2(b^(m+γi) + 1)·b^(i−m)/b^(2(1−c+6γ)i) ≪ b^((2c−1−11γ)i) → 0
    (c < 1/4): ≤ 1/4 for large b. This is the record's "√Λ/N = o(1)" made finite.
  - (n − 1)/N ≤ w with w = |J|: the samples of a half-open J of length w span less than w; every piece the record
    uses (J itself; J on one side of |t − t₀| ≤ Λ^(−1/3)) is an interval in t, hence consecutive grid indices k, …,
    k + n − 1, as `grid_sum` requires.
  - The lower bound B: v = 0 gives |2u| ≥ 2K (B = 2K, a = 1); dist(J, t₀) ≥ a gives |bend| = 6|v||t − t₀| ≥ 6|v|a
    with |v| ≍ K when t₀ ∈ [1/4, 1] (record §2.2); the case t₀ ∉ [1/4, 1], v ≠ 0 is the record's "|2u + 6vt| ≫ K on
    I", which I did not re-derive (it is the record's claim, not 276's).
  - **Constant sign is not a hypothesis of the Lean and need not be:** B ≤ |bend| on an interval with bend
    continuous (linear) forces one sign; in `variation` Darboux gives it for any derivative h.
  So a piece of the record meets the three finite hypotheses of `grid_sum` for large b, with B = cKa, U = 13K.

**(f) The use of pull request 274** (grep of every 274 name in the seven files, and the printed statements in
`Check274.log`): `wave` and `unit_wave` (|wave x| = 1); **`first_difference`** (in `middle` only: hypotheses 0 < δ,
δ ≤ 1/2, all differences j + 1 < n' in one strip [a + δ, a + 1 − δ], weak monotonicity j + 2 < n' in either
direction; conclusion ≤ q(δ/2) ∧ q(δ/2) ≤ 2/(πδ)); `point`, `between`, `gap` (point(j + 1) − point(j) = h);
`sample_slope` (with h = 1, F continuous on [r, r + m], F′ = g on the open span, j + 1 < n: an interior t with
increment = g(t)); `phase`, `speed`, `bend`, `phase_deriv`, `speed_diff`, `spanGrid`. Not used: `first_derivative`,
`speed_order`, `on_grid`, `shifted_grid`, the equality modules. **If 274 were withdrawn**, everything that does not
pass through `first_difference` stands with one-line replacements for the trivial items (definitions, |e(x)| = 1,
`gap`, the mean value step `sample_slope`, the algebra `phase_deriv`/`speed_diff`): `across`, `ordered`, `separated`,
`hull`, `narrow`, `simple`, `fibre`, `floors`, `fixed_sign`, `secant`, `step_value`, `derivative_gaps`,
`derivative_span`, `diameter`, `speed_deriv`, `grid_mem`, `speed_range`. **Would fall:** `middle`, `band`,
`charged`, `discrete`, `variation`, `small_span`, `second_derivative`, `grid_sum` (all the bounds on sums). As files
none compiles without 274's modules (`SDSpacing` imports `KLGrid`).

**(g) The claim's rules (issue 275), as the assignment writes them out.** Met, one by one: μ positive (`0 < μ`
everywhere) — met; trivial estimate at large μ (`simple`, branch μ > 1/4) — met; split at distance √μ with both
boundary equalities to the middle, δ = 1/2 included — met (strict outer filters); both directions (`Gaps`
disjunction) — met; negative values (floors in ℤ) — met; jumps over empty bands (image of attained floors) — met;
disjoint coverage of the actual terms (`sum_fiberwise_of_maps_to` plus the last term) — met; bound by the range
across many integer crossings (V + 2) — met; last unpaired term charged once — met; zero, one and two samples — met
(statements for all n); constant curvature of either sign — met (`fixed_sign`); changes of origin (real r; k, ξ in
the grid) — met; the 2π convention — met; direct sums against the pieces, resonant phases included — met by the
contributed check as described (not run); my own runs compare direct sums with the pieces on 7,072 sums but did not
single out integer-increment (resonant) phases; for real derivative input the spacing with no interval beyond the
extreme samples — met (`step_value` stays in [r, r + m]); no claim of the resonance count, the full transfer or a
conjecture result — met (notes' last paragraph).

**(i) The contributed `check.py`** (read, not run). Its counts reconcile with the code: 6 × 2 = 12 sums from the
tick and integer-increment sequences, 504 `quadratic` calls × 2 = 1,008 (504 of them with δ ∈ {51/100, 1, 2}, the
large regime, where `check` only asserts |S| ≤ n and `quadratic` asserts 4Mδ + 9/δ with C = 1), 4 grids: 1,024.
The 616 integer differences and 22 boundary hits I did not recount. Float sums with tolerance 10^(−8); the grid
test checks the exact second difference (R/N²)·bend at the middle sample. Vacuous parts: in the large regime the
partition is not exercised; only C = 1 is tested.

## My own programs (`A/sd_check.py`, output `A/sd_check_full.out`; run on the M4, nice 19, 35 s)

Exact rationals for every hypothesis, partition and count; sums in 70-digit decimal arithmetic (phase reduced
exactly mod 1, Taylor cos/sin, each term error < 10^(−60), every comparison required to hold with margin 10^(−50)).
963,645 exponentials. All assertions pass:
- 7,072 `discrete` instances (quadratic phases with gaps exactly μ and 5μ/2, both signs, origins 0, −37, 11/3,
  offsets putting d_0 on a + δ, integer linear perturbations (|S| unchanged); 400 random monotone sequences with
  steps μ, larger, and jumps of 1 to 6 over empty fibres, both directions, negative values; δ ∈ {1/2, 1/3, 1/4,
  1/8, 1/16, 1/32}; n ∈ {0, 1, 2, 3, 5, 17, 64, 150, 300} and random to 300): Lean's partition term by term —
  floors ≤ V + 2, outer pieces ≤ 1 + δ/μ, every middle run consecutive and in its strip, 33,191 middle runs
  ≤ q(δ/2) (4,948 single terms at δ = 1/2 equal to q(1/4) = 1), 61,988 bands ≤ 4/δ, every index once, the last
  term once, direct sum = sum of pieces; 14,538 increments exactly on a + δ or a + 1 − δ, all in the middle.
- 448 `second_derivative` cases: cubic F with h running linearly from ±μ to ±Cμ (C = 1, 3), μ from 1/1024 to 4
  (both sides of 1/4), origins 0 and −25/2, n = 0 to 300.
- 2,273 grids (of 3,456 generated) meeting all hypotheses exactly: N ∈ {64, 201/2, 4096}, k ∈ {−50, 0, 37,
  2732}, ξ ∈ {0, 1/3}, six (u, v), R up to 4096, n up to 128; exact second differences = (R/N²)·bend.
- Largest ratios observed: |S| / (1 + 4(V + 2)/√μ) 0.245; |band|·δ 1.375 (bound 4), and 1.373 in a random search
  for large single-fibre sums; `second_derivative` 0.116 (μ ≤ 1/4), 0.133 (μ > 1/4); grids 0.103.
- Mutants: V + 1 floors fails (1,543 cases); gaps that change direction fail (alternating 1/4, 3/4 at μ = 1/4:
  |S| up to 10.1 times the bound); non-strict outer pieces count 7,274 boundary terms twice; the last term not
  charged leaves index n − 1 uncovered (3,472 sums) but the bound (V + 2)·4/√μ itself never failed on my cases.
  **3/δ a band never failed** (|band|·δ ≤ 1.375 everywhere; room about 2.9 in the band constant). **The bound
  without μ ≤ 1/4 never failed in my runs**, and cannot except in one corner: gaps ≥ μ force V ≥ (n − 2)μ, so
  1 + 4(V + 2)/√μ ≥ n for n ≥ 3 and μ > 1/4; at n = 2 `Gaps` is vacuous and f = (0, 1), μ = 100 gives |S| = 2 >
  1 + 8/10 (by hand). So the μ ≤ 1/4 hypothesis of `discrete` is needed for the proof (δ ≤ 1/2), not for the
  truth of the bound except at n = 2.

## Differences from the record (none an error)

1. Second estimate: O_C(M√μ + 1/√μ) becomes 4CM√μ + 9/√μ, for every μ > 0, C ≥ 1, M ≥ max(1, n − 1); cutoff 1/4
   in place of 1/16; regularity only on the hull of the samples; samples r + j for any real r (the record: the
   integers of an interval); constant sign derived (Darboux), not assumed; h need not be continuous.
2. The sketch's "O_C(1 + Mμ) unit intervals" is V + 2 attained floors with V = MCμ; its "within √μ of an integer"
   is the two outer windows of width δ = √μ inside each fibre, with the boundary points in the middle.
3. Piece bound: O(N/√(Λa)) becomes 13N/√(RB) = (13/√c)·N/√(Λa) with B = cKa; "variation O(βKw) = o(1)" becomes
   (R/N)wU ≤ 1 (variation at most 1, not o(1)); "√Λ/N = o(1)" becomes RB/N² ≤ 1/4; the piece's length enters as
   (n − 1)/N ≤ w; an upper bound U on |2u + 6vt| is a hypothesis (the record has it implicitly, U = 13K). The Lean
   asks B ≤ |2u + 6vt| on the open span; the record's "≫ Λa/N² with constant sign" implies it.
4. The phase is R(ut² + vt³) in place of k·z(t) with z = R_*P mod 1: equal modulo 1 for integer u, v.

## The sentence the record may state

"Pull request 276 (claim 275, `contrib/lumen/second-derivative/`, namespace `Lumen.Second`, on `KLGrid` of pull
request 274): proved in Lean, compiled here unmodified, statements audited against the recorded text: the second
estimate of C4.37 §2.1 with explicit constants — for real r, n ≥ 0, F continuous on [r, r + m] (m = max(n − 1, 0))
with F′ = g, g′ = h on (r, r + m), μ > 0, C ≥ 1, M ≥ max(1, m) and μ ≤ |h| ≤ Cμ there,
|Σ_{j<n} e(F(r + j))| ≤ 4CM√μ + 9/√μ (and, discretely, 1 + 4(V + 2)/√μ for 0 < μ ≤ 1/4 when the second
differences are ≥ μ in one direction and the increments have range ≤ V); and the piece bound of its §2.3 in the
form |Σ_{j<n} e(R(ut_j² + vt_j³))| ≤ 13N/√(RB), t_j = (k + j + ξ)/N, for integers k, u, v, real ξ, R, N, B > 0,
B ≤ |2u + 6vt| ≤ U on the open span of the samples, RB/N² ≤ 1/4, (n − 1)/N ≤ w and (R/N)wU ≤ 1; these three
inequalities hold on the record's pieces for large b (B = cKa, U = 13K). It rests on `first_difference` of pull
request 274 (the first estimate of §2.1)."

It must not state: the partition into intervals, the resonance count of §2.2, the near-vertex argument, the sum
over pieces or (2), (5) or (1) of C4.37, any threshold in b, the transfer, the chain as a whole, anything on
conjecture 4 beyond "open".

## What should stop the recording

Nothing in 276 itself. **Its bounds on sums all pass through `KL.first_difference` of pull request 274, which I
did not referee**: the recording of 276 as proved should wait for, or be stated as resting on, the outcome of the
checks of 274 (`first_difference` with the hypotheses listed in (f)). The record's own claim for the case
t₀ ∉ [1/4, 1], v ≠ 0 (|2u + 6vt| ≫ K on I) is not part of 276 and was not re-derived here.

## What I did not check

The Lean proofs beyond reading (no compile by me; tactic steps `field_simp; linarith` trusted to the compile,
whose arithmetic I redid by hand above). The 616 integer differences and 22 boundary hits of `check.py`. Pull
request 274 itself. Resonant (integer-increment) phases were not singled out in my runs.

## Rule breaches of my own

None known. All computation on the M4 in my assigned folder there (busy count read before each start:
0 or 1), foreground with timeout, nothing left running there or here; Python on ivory only for one-line file
edits under `timeout 20`, `nice -n 19`; nothing under `/tmp`. Two first quick runs stopped on my own type error
and on a rounding-equality assertion (q(1/4) = 1); both fixed, error files read with the home path masked and
deleted on the M4.
