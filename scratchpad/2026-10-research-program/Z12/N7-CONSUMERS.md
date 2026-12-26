# N7: the consumers of the rows that fail at b = 2ℓ

Report of brief `Z12/BRIEF-N7.md` (addendum to N6). Files `Z12/n7/`. One agent, alone. Labels [P], [C], [J], [L].

## State and next step

- 22:05 UTC (`date -u`): file created; brief read. Next: read the consumers, R14 first.
- 22:11 UTC (`date -u`): read the consumers of R14 (`low_grid_mixing`, `weighted_line`, `block_mix`, `block_step`,
  `transfer`), R18/R19 (`no_smallAC` → `rationalAC` → `slope_testAC`), R15b/R21 (`ratiosAH` in `possible_blockAH`,
  bands `bandAI`), R17 (`Retained.no_small` → `Window.retained` → `cell_*` → `Pick.plenty` → `Plenty` → `pooled`,
  `Selection.pool`, `discard_bound`, `small_rate`). Next: a small exact check of R14 at the consumer level.
- 22:11 UTC: `n7/parity.py` (exact counting, b ≤ 16, under `timeout 20`, about a second) → `n7/parity.out`.
- 22:13 UTC (`date -u`): report written (§0–§4). Next step if continued: R14 at the level of `block_step`'s conclusion
  (§2.1, the open statement), e.g. by TL.6's conditioning on classes mod 2^m; and a reading of the paper's §15 beyond l. 1380.
- 22:13 UTC (`date -u`): Prop N7.0 sharpened (exact extremal modes; the consumer inequality `absorb_signs`); `ps` read: no
  process of mine. Handed back.
- 22:32 UTC (`date -u`): repairs from `Z12/N7-REFEREE.md` applied in place (last section). The referee's single-wave
  proof (§A.3 there) checked by me against `low_pair_bound`, `actualLine`, `offsets`, `cost_square` (gen39). No new
  research, no computation in this step.
- Nothing of mine runs anywhere. The M4 and eventeo were not used.

## 0. Result in brief (limits first)

- **Nothing about the existence of nice numbers at b = 2ℓ is proved or claimed.** No Lean. Every (S) below is a
  replaced step proved here [P] plus a cost checked against a named inequality of the consumer; the rest of each
  consumer's proof is [L] (read, not re-proved), and none of it was compiled.
- **Answer: a second obstruction is found, at R14 (the low transfer).** At b = 2ℓ the package's two uniform lemmas
  `low_pair_bound` and `low_grid_mixing` are FALSE in the whole range `block_mix` needs (the referee's single wave,
  §2.1, checked by me): class (K) for these two lemmas. Prop N7.0 [P] caps any uniform per-mode saving at
  2·2^⌈(k+1)/2⌉, against ≥ 111·20^(4d)·b⁶ needed (`absorb_ge`). The conclusion of `block_mix`/`block_step` for the
  actual signed tests is (O): not decided; the referee's exact data (§2.1) favour an f-specific bound.
- **Counts (8 rows): (S) 7: R15b, R16 (only for ℓ > 2^(701/29)), R17, R18, R19, R21, R22 (Lean step only); (O) 1:
  R14 (its consumer `block_step`; inside it the lemmas `low_pair_bound`, `low_grid_mixing` are (K)); (K) as a row: 0.**
- **The open statement (R14):** b = 2ℓ (ℓ an odd prime) with s ≥ 8192 and 2^s ≤ b; every ν : Fin b → ℕ with D ν ≤ 4
  and room b + 4(r+k+1) ≤ 2·size ν; 12 ≤ u, 80u ≤ r, r + 16u ≤ 192u, k + 1 = 16u: |normalized ν (r+k+1) −
  normalized ν (r+k)| ≤ b^(−3). This is the port's `Low.block_step` (there b = p^A, 8192 ≤ s, 2^s ≤ b) with b = 2ℓ in
  place of b = p^A; it gives `transfer` and hence `exterior` as in the package.
- **Proved here [P]:** Lemma N7.1 (the ℓ-adic replacement of `no_smallAC` inside `slope_testAC`, under ScaleAC's
  c ≤ R¹⁷, J ≤ R⁵), N7.2 (`ratioAG` for
  bands whose start and width are powers of b), N7.3 (`Retained.no_small` with ℓ^g ∤ m, ℓ^g ∤ d), N7.4 (the
  discarded-a count with ℓ^g), Prop N7.0 (the uniform saving at R14 is capped, so its route fails), and the cost checks.

## 1. Table

| Row | Consumer (in the closure) | What it takes | Class | Replaced step and cost (slack) |
|---|---|---|---|---|
| R14 | `low_grid_mixing` → `weighted_line` → `block_mix` → `block_step` → `adjacent` → `transfer` → `high_first`, `exterior` | for every non-killed mode p: X·N_p ≤ 2B (`mode_energy`), summed in L² (Parseval) | **O** (`block_step`); **K** for `low_pair_bound`, `low_grid_mixing` | single wave refutes the two lemmas once X > 111·2^(k+2) (§2.1); N7.0 caps X at 2^(8u+1) against 111·20^(4d)b⁶; open statement in §0 |
| R15b | `dy_pow` in `rowsAH`, `progressionAH`, `denseAH` | R a power of the prime of W, only to feed `ScaleAC.box` (`ru`) and `ratio_powAG` | S | not needed once N7.1 replaces the box and N7.2 the ratio; cost none |
| R16 | `separateAG` (→ `quadAG` → `cleanAG`) via `prime_splitAG` | the split of R^710 between C and X | S, only for ℓ > 2^(701/29) ≈ 1.9·10⁷ | N6.6 [P]; slack 730 against 701(1 + log_ℓ 2) |
| R17 | `Retained.no_small` → `Retained.mode` → `Window.retained` → `cell_energy`/`cell_mean`/`cell_actual` → `Pick.cell`/`Pick.plenty` → `Plenty` → `pooled` → `small_rate` | G ∤ q·3jmd for R ∤ m, R ∤ d; R^15 ∣ G; q, j ≤ R² | S | N7.3 with ℓ^g in place of R in the exclusions; N7.4: 1028/R → ≤ 7/ℓ^g (the referee's derivation); `small_rate` slack (y² ≥ R^(−1/2) ≥ 2^g/R) |
| R18 | `drop_shift` (in closure only as the first step of `no_smallAC`) | M ∣ aR from M ∣ au | S | subsumed by N7.1 (no `drop_shift` needed) |
| R19 | `no_smallAC` → `rationalAC` → `slope_testAC` → `actual_slopeAC` → `poly_testAC` → `slope_seriesAC` → `polynomial_feeAC`, the `*AG` chain, `denseAH` | W ∤ a′m for the Dirichlet denominator 0 < m < 4L⁴, a′ = 3cj + A·a | S | N7.1, with the added hypothesis 3cJ < ℓ^(42g) (from ScaleAC's c ≤ R¹⁷, J ≤ R⁵) carried into `slope_testAC`, `actual_slopeAC`, `poly_testAC`; exponent of W multiplied by 1 − log_b 2; slack L^(16(1−log_b 2)) > 12L^(4+22/430) (`ScaleAC.room`: L¹⁶ ≤ W) |
| R21 | `ratiosAH` in `possible_blockAH` (→ `lower`, `upper`, `cross` of `SceneAG`) | `ratioAG R U V`: V ≤ U·R^10 or U·R^10 ∣ V, V the band's scale | S | N7.2: bands in the closure are `bandAI` (start b^place, width b^len), and U = b^(L−g−q) from `baseAI` [L]; cost none |
| R22 | paper §15 §2 (l. 1380); its Lean counterpart is `separateAG`'s second branch (v(r + jR^10 d) = v(r)) [J] | one-prime valuation | S (Lean step only) | as R16 (N6.6); the paper's text beyond l. 1380 was read by nobody |

## 2. The rows

### 2.1 R14 (O for `block_step`; K for `low_pair_bound`, `low_grid_mixing`): the low transfer

**What the consumer takes [L].** `mode_energy` (LowFourier) bounds, for each mode p of (ℤ/B)², B = 2^e (port: p₀^e),
X·Σ_x |resonant|² ≤ 2B·|coeff_p|² using `active_count` (X = 2^a, 2a + 1 ≤ k, K = 2^k) for every p not killed by K
(killed modes have coefficient 0 by `coarse_zero`, since the centred test has zero fibre sums mod K); `low_grid_mixing`
sums this over p by Parseval: an L² bound with ONE saving X for all modes. `weighted_line` turns it into
|error| ≤ mixCost/b^r; `block_mix` needs 16·16^d·|error|/b^d ≤ b^(−3) with d = r + k + 1 ≤ 192u, using X = b^u,
k + 1 = 16u, and the divisor count; `block_step` sums over all 2^(#tokens) test sets P (signed tests: any subset of
tokens, so V is an arbitrary bounded function of the top pair); `transfer` iterates over at most b steps.

**Prop N7.0 [P] (the uniform saving is capped).** Let b = 2ℓ, B = b^(k+1), K = b^k, and p = (ℓ^(k+1)w₁, ℓ^(k+1)w)
with w odd. Then p is not killed by K (2^(k+1) ∤ ℓ^(k+1)w·2^k), and N_p := #{x < B : B ∣ 2p₁x + 3p₂x²} satisfies
N_p/B = 2^(−⌈(k+1)/2⌉) when w₁ = 0. Hence any X with X·N_p ≤ 2B for all non-killed p has X ≤ 2^(⌈(k+1)/2⌉+1).
*Proof.* By CRT N_p = N₂·N_ℓ. Mod ℓ^(k+1) both coefficients vanish: N_ℓ = ℓ^(k+1). Mod 2^(k+1), with w₁ = 0 the condition
is 2^(k+1) ∣ 3ℓ^(k+1)w·x², i.e. 2^⌈(k+1)/2⌉ ∣ x: N₂ = 2^⌊(k+1)/2⌋. So N_p/B = 2^(⌊(k+1)/2⌋−(k+1)). ∎ (Lemma N6.7 shows
2·2^(−t/2) is the worst 2-adic ratio, so these modes are extremal up to the factor 2.)
**Consequence for `block_mix` [P from N7.0, the consumer read as L].** `block_mix` takes X = b^u, k + 1 = 16u,
d = r + k + 1 with 80u ≤ r, and needs `absorb_signs` (port: `absorb_ge`): 111·20^(4d)·b⁶ ≤ X, to absorb the sign and
normalisation losses 16·16^d of the signed tests. With N7.0, X ≤ 2^(8u+1), while 20^(4d) ≥ 20^(384u) > 2^(8u+1): no
choice of r, k, u satisfies both. So the route "uniform per-mode saving + Parseval" cannot give `block_mix` at
b = 2ℓ. N7.0 does NOT exclude an f-specific bound (on Σ_p (N_p/B)|c_p(f)|² for the actual tests).

**The two uniform lemmas are false (the referee's §A.3; checked by me line by line against `low_pair_bound`,
`actualLine`, `offsets`, `cost_square` in gen39) [P].** Let B = b^(k+1), P with B ∣ P (so 2^(k+1) ∣ P), f = wave B p,
p = (0, ℓ^(k+1)): f(c) = e(c₂/2^(k+1)), ‖f‖ ≤ 1, and its fibre sums mod K = b^k vanish (Σ_(t<b) e(ℓ^k t/2) = Σ(−1)^t = 0,
b even). `actualLine P B x f` averages f over the offsets of x + Pz, z < B; the cube offset is
⌊x³/P⌋ + 3x²z + 3xPz² + P²z³ ≡ c(x) + 3x²z (mod 2^(k+1)), so actualLine = e(c(x)/2^(k+1))·[2^⌈(k+1)/2⌉ ∣ x]. With
w(x) = conj e(c(x)/2^(k+1)) the sum Σ_(x<P) w·actualLine = P·2^(−⌈(k+1)/2⌉), whose square is ≥ P²/2^(k+2). In
`block_mix`'s instance `cost_square` makes the right side of `low_pair_bound` ≤ 111·P²/X; so the lemma would force
X ≤ 111·2^(k+2) = 111·2^(16u+1), false for X = b^u as soon as b ≥ 2^17 (u ≥ 12), i.e. for every b ≥ 2^8192. The same f
refutes `low_grid_mixing` (a statement over all fibre-centred f). These two lemmas are (K) at b = 2ℓ.

**What the data show (the referee's §A.4) [C, theirs].** For the centred test "low digits and top pair all
distinct" at b = 6, 10, 14 and k ≤ 2, the N7.0 modes carry an energy fraction ≈ 0.06/ℓ^(2k), and the total saving
ratio tracks b^(−(k+1)/2) as at the prime-power control b = 8. My earlier judgement that the tests have no reason to
carry tiny energy there is WITHDRAWN: the data point the other way. They do not show it for the signed tests of
`block_step`, for D ν ≤ 4, at larger k, or at the precision 16^(−d)b^(−3).

**Why not (K).** (K) would need `block_step`'s conclusion to be false. [C] `n7/parity.py` (exact counts, n < b^(r+k+1),
r = 1): the largest deviation over low words w of P(top digit of n² even | w) from P(even) at depth k:
b = 10: 0.80, 0.41, 0.27, 0.080 (k = 0..3); b = 14: 0.64, 0.43, 0.13 (k = 0..2); b = 12: 0.25, 0.18, 0.10;
control b = 16: 0.63, 0.094, 0.023. At b = 10 and 14 the deviation decays with k, at the last steps by a factor
≈ 3.3 per digit (≈ √b, not √2): the data at these tiny sizes do not show the 2-adic modes carrying a persistent
bias, so they neither refute the statement nor support it at the required precision 16^(−d)b^(−3). Hence `block_step`
is (O), while the two lemmas above are (K). [L] TL.6 proves
the analogous stability |ρ_d − ρ_D| ≤ b^(−10) (d ≥ ⌈ln b⌉) for the plain low tail law at EVERY large base, by
conditioning on classes mod 2^m s^k and keeping only the large prime's saving; whether that method covers
`normalized ν` (prescribed tokens, D ν ≤ 4) and gives b^(−3) per step was not checked.

### 2.2 R18, R19 (S): the quadratic Weyl sum of the dense layer

**What the consumer takes [L].** `rationalAC` (BoxAC W A L, A ∤ a): Dirichlet gives 0 < m ≤ 4L⁴ with
|m·a/W − p| small; `no_smallAC` (via `drop_shift`) gives W ∤ a·m; then `nonzeroAC` and `modular_strideAC` (sizes only,
6mL⁵ ≤ W) give ‖Σ_(i<K) e(a i²/W + …)‖ ≤ 8W/L. Its only caller in the closure is `slope_testAC`, with a′ = 3cj + A·a,
0 < |j| < J, 3cJ ≤ A, a ∈ ℤ arbitrary; above it `actual_slopeAC`, `poly_testAC`, `slope_seriesAC` (ScaleAC:
36 ≤ R, R⁴³⁰ ≤ L, L¹⁶ ≤ W, J ≤ R⁵, c ≤ R¹⁷), and `ScaleAC.box` builds the box with A = R⁴², T = L⁵. `drop_shift` occurs
in the closure only inside `no_smallAC` [L, closure table: AuxVertical contributes `drop_shift` alone].
At b = 2ℓ `rationalAC` as stated is false (a/W = 1/2^f with small f; N6 C7 at the row level), so the replacement is
made in `slope_testAC`'s setting.

**Lemma N7.1 [P].** Let b = 2ℓ, R = b^g, A = R⁴², W = b^x, ScaleAC sizes as above INCLUDING c ≤ R¹⁷ and J ≤ R⁵
(so 3cJ < ℓ^(42g)), and a′ = 3cj + A·a with 0 < |j| < J, a ∈ ℤ. Then for every integer 0 < m ≤ 4L⁴: W ∤ a′·m, provided ℓ ≥ 3 and b ≥ 4.
*Proof.* 3c|j| < 3cJ ≤ 3R²² < ℓ^(42g) (as 3·2^(42g) < b^(20g)), so v_ℓ(3cj) < 42g ≤ v_ℓ(A·a) for a ≠ 0, whence
v_ℓ(a′) = v_ℓ(3cj) ≤ log_ℓ(3R²²) (also for a = 0). Then v_ℓ(a′m) ≤ log_ℓ(3R²²·4L⁴) ≤ log_ℓ(12·L^(4 + 22/430)).
And v_ℓ(W) = x with ℓ^x = W·2^(−x) = W^(1 − log_b 2) ≥ L^(16(1 − log_b 2)) ≥ L⁸ (b ≥ 4). Since 12·L^(4.06) < L⁸
(L ≥ R⁴³⁰ ≥ 36⁴³⁰), v_ℓ(a′m) < x = v_ℓ(W): W ∤ a′m. ∎
The hypothesis c ≤ R¹⁷, J ≤ R⁵ is not carried by `slope_testAC`, `actual_slopeAC`, `poly_testAC` (they have only
3cJ ≤ A, under which c = ℓ^(42g), j = 1 is allowed and the argument fails); all three must be restated with
"3cJ < ℓ^(42g)" (their only caller in the closure is under `ScaleAC`, which supplies it [L]). Then, as the rest of
`rationalAC` uses only W ∤ a′m and sizes, `slope_testAC`'s bound J·(8W/L) holds unchanged. Cost: the
exponent of W enters as 1 − log_b 2 (≥ 1/2); slack: `ScaleAC.room` L¹⁶ ≤ W against the needed L^(4.06) [P].
No power-of-one-prime hypothesis remains on R, W, L (`ScaleAC.box`, `BoxAC.powers`, `DataAH.dw`/`dl`, `dy_pow`): their
only use was to supply `no_smallAC` [L, port log legs 2–3b: "the only consumption is `s.box`"].

### 2.3 R15b, R21 (S): ratios of band scales

**What the consumer takes [L].** `possible_blockAH` calls `ratiosAH s.base we b.band` to get `ratioAG R U (scaleAH band)`
(scale = (R⁴²W)²/(start·width)) and hands it to `SceneAG.lower`, `.upper`, `.cross`. `ratiosAH` proves it from "R, U,
scale all powers of 2" (`dy`, `Nat.dvd_prime_pow`, `ratio_powAG`). The only band constructor in the closure is
`bandAI` (AuxSelection: start b^(placeAI …), width b^(lenAI …)); `targetBandAH` is outside the closure [L, closure
table].
**Lemma N7.2 [P].** If R = b^g, U = b^μ (as `baseAI` supplies: U = b^(L−g−q) [L]), W = b^ω and a band of R⁴²W has start b^σ and width b^λ, then
`ratioAG R U (scaleAH band)` holds. *Proof.* `fits` gives σ + λ ≤ 2(42g + ω), so scale = b^(84g + 2ω − σ − λ) =: b^ν;
if ν ≤ μ + 10g then scale ≤ U·R^10, else U·R^10 = b^(μ+10g) divides b^ν. ∎ Cost none. (`ratiosAH` restated for
b-power bands; `dy_pow` becomes unnecessary.) The residual risk: a band in the closure not built by `bandAI`; I found
none by the closure table, a name-level check only [J].

### 2.4 R16, R22 (S): `separateAG`

`separateAG`'s conclusion is consumed as stated by `quadAG` (→ `cleanAG`); at R = b^g it is true for ℓ > 2^(701/29)
by N6.6 [P] (proof there; slack 730 > 701(1 + log_ℓ 2)). The split `prime_splitAG` is used only inside it. The paper's
l. 1380 is the same step in words [J]; R22 is confirmed only as this Lean step: the paper's text beyond l. 1380 was
read by nobody. Other users of the split
(`pp_mode_block` in LowFourier, `pp_low` in LowArithmetic) belong to R14 and R6.

### 2.5 R17 (S): the upper estimate

**What the consumer takes [L].** `Retained.mode` bounds Σ_(i<R²⁰) e(j·delta(i)) ≤ R²⁰/Y: by contradiction, a Dirichlet
q ≤ R² with |q·3jmd/G − p| tiny would force G ∣ q·3jmd, excluded by `Retained.no_small` (G = Q/(P²R²³), R¹⁵ ∣ G from
P²R³⁸ ∣ Q). `Window.retained` builds `Retained` from sizes (P²R³⁸ ≤ Q) and comparability of scales; for powers of b
this is R15a (total order) [P]. m and d come from `Plenty`: d ∈ [R²⁰, R²⁵), m = u a ≤ R¹⁰⁰ (`Selection`), with
R ∤ d, R ∤ m. `pooled` (via `Selection.pool`) treats the excluded (d, a) trivially: d with d < R²⁰ or R ∣ d, and a in
`discarded` (R ∣ m_a), at most 512·R²¹⁰/R by `discard_bound`; result (3y² + 1028/R); `small_rate` uses 1/R ≤ y⁴.
At b = 2ℓ the hypothesis R ∤ m, R ∤ d does not give `no_small` (N6 C8: m = 2^(15g), d = ℓ^(24g) lie in the ranges).
**Lemma N7.3 [P].** b = 2ℓ, ℓ ≥ 3, R = b^g, R¹⁵ ∣ G, 0 < j, q ≤ R², ℓ^g ∤ m, ℓ^g ∤ d, m, d ≠ 0: G ∤ q·3jmd.
*Proof.* v_ℓ(q·3j) ≤ log_ℓ(3R⁴) = 4g(1 + log_ℓ 2) + log_ℓ 3 ≤ 8g + 1, v_ℓ(m), v_ℓ(d) ≤ g − 1, total ≤ 10g − 1 < 15g ≤
v_ℓ(G). ∎ So `Plenty`, `Retained`, `cell_*`, `Pick.*` are restated with "ℓ^g ∤" in place of "R ∤" (a stronger
non-divisibility, so `Retained`'s own fields R ∤ m, R ∤ d still follow).
**Lemma N7.4 [P] (the discarded a).** With m_a as in `Selection` (1 ≤ m_a ≤ R¹⁰⁰, ‖6m_a·a/R²¹⁰‖ ≤ R^(−100)):
#{a < R²¹⁰ : ℓ^g ∣ m_a} ≤ 2R²¹⁰/ℓ^g + 6R¹⁰⁰(210g + 1)².
*Proof.* Write m_a = ℓ^g k, 1 ≤ k ≤ K := R¹⁰⁰/ℓ^g. For fixed c = 6ℓ^g k let h = gcd(c, R²¹⁰), M = R²¹⁰/h; as a runs over
[0, R²¹⁰), c·a mod R²¹⁰ runs h times over the multiples of h, so #{a : ‖ca/R²¹⁰‖ ≤ R^(−100)} ≤ h(2M·R^(−100) + 1) =
2R¹¹⁰ + h. Sum over k: 2K·R¹¹⁰ + Σ_k gcd(6ℓ^g k, R²¹⁰) ≤ 2R²¹⁰/ℓ^g + 6ℓ^g·K·τ(R²¹⁰), using Σ_(k≤K) gcd(k, N) ≤ K·τ(N);
τ(R²¹⁰) = (210g + 1)² and ℓ^g K = R¹⁰⁰. ∎ The excluded d: #{d < R²⁵ : d < R²⁰ or ℓ^g ∣ d} ≤ R²⁰ + R²⁵/ℓ^g.
**Cost and slack.** The term 1028/R of `pooled` becomes at most C/ℓ^g with C ≤ 7: the referee read
`Selection.pool` line by line (N7-REFEREE §D: 6/ℓ^g + 12(210g+1)²/R¹¹⁰ + 2/R⁵ + 2/R²⁵ ≤ 7/ℓ^g) [P, the referee's
derivation; I did not redo it]. `small_rate` needs 4(32/R + 128(3y² + 7/ℓ^g)) ≤ (1000y)²: from 1/R ≤ y⁴ ≤ 1 one has
y² ≥ R^(−1/2), and 7/ℓ^g = 7·2^g/R ≤ 7y² once 2^g ≤ R^(1/2) (b ≥ 4); the left side is ≤ 5248y² ≤ 10⁶y². Cost: the discard term's exponent of R multiplied by 1 − log_b 2.

## 3. Is the sparse bridge the only obstruction?

No. There are two obstructions at b = 2ℓ within the package's design. (1) The sparse bridge (N6.2, N6.2′): no
spectrum serves both of its consumers. (2) The low transfer (R14): the package's two uniform lemmas
`low_pair_bound` and `low_grid_mixing` are false at b = 2ℓ (one wave, §2.1), and the conclusion of `block_step` for
the actual signed tests is open; small exact data (centred-test energy ≈ 0.06/ℓ^(2k) on the 2-adic modes, the
referee's) favour an f-specific bound, and TL.6 is a lead [L]. The seven (S) rows (R15b, R16 for ℓ > 2^(701/29),
R17, R18, R19, R21, R22 as a Lean step) each stand at the level "replaced step proved on paper plus the consumer read
as text; nothing compiled". Nothing about the existence of nice numbers at b = 2ℓ follows.

## 4. Not read, limits, slips

- **Not read by me:** `Selection.pool`'s proof beyond its statement (the constant C of §2.5 is the referee's); `SceneAG.lower/.upper/.cross`
  (they receive `ratioAG` as a hypothesis); `Retained.factor`'s proof; the bodies of `cell_mean`'s `moment` and of
  `combine`; the eight LowFourier statements' proofs; `mixCost` and `rate_step` in detail (the role of X in `absorb_signs` is read from
  `block_mix`'s text, not re-derived); the paper's §15 beyond l. 1380; TL.6's text.
- **Limits:** closure membership is read from the outside audit's tables (pre-port names). Every (S) assumes the rest
  of its consumer is base-general as read; nothing compiled. The parity data are tiny bases and one test function.
- **Slips:** none. One Python run on ivory under `timeout 20`, about a second; nothing under /tmp; no subagents.

## Corrections after the referee

All eight points accepted; none disputed. I checked point 1's proof myself against the gen39 sources.
- §0, §1, §2.1, §3: `low_pair_bound`, `low_grid_mixing` are (K) at b = 2ℓ (single wave); `block_step` stays (O).
- §2.1: my [J] on the tests' energy withdrawn; the referee's data stated with their limits; f-specific bound not excluded.
- §0, §1, §2.2: N7.1 now assumes c ≤ R¹⁷, J ≤ R⁵ (3cJ < ℓ^(42g)), to be carried into the three restated consumers.
- §0: the open statement written with s ≥ 8192, 2^s ≤ b in place of an undefined B.
- §1, §2.3: N7.2 says that U = b^(L−g−q) comes from `baseAI`.
- §1, §2.5: C ≤ 7, the referee's derivation, replaces my [J].
- §0, §1, §2.4: R16 only for ℓ > 2^(701/29); R22 only as the Lean step, the paper beyond l. 1380 read by nobody.
- §3: verdict rewritten (two obstructions; the (S) rows at "proved on paper + read as text; nothing compiled").
