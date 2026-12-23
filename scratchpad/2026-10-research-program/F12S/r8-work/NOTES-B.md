# NOTES-B (round 8, builder B), newest leg first

# Track N

## Track N, N5b, FOR BUILDER H: DONE 20:56 UTC (statements as fixed at 20:36, all proved)

**Compiled (eventeo, `date -u` in the same calls):** `R8NYwDefs` (48 lines, sha256 `64c646536116fd0e`, exit 0, 0.7 s,
20:41 UTC, 0.5 GB); `R8NYw` (882 lines, sha256 `125ff70bf71ffc6f`, exit 0, 25.4 s, 20:56:02 UTC, 6.7 GB);
`R8NCheckYw` (18 lines, sha256 `636c6dbb5c369d7c`, exit 0, 5.8 s): all 15 theorems below depend on
`[propext, Classical.choice, Quot.sound]`. No `sorry` or forbidden keyword. Extra exported names (namespace
`F12S.R8.NY`): `qYE` (abbrev `((qv YE : ℚ) : ℝ)`), `YE_eq`, `YE2_pos`, `qYE_eq`, `YE_ge`, `yw_env`
(`Y_i ≤ qYE/|i|²`), `yw_nonneg`, `yw_even`, `VY_eq`, `KY_bound`, `VP_bound`, `BY_bound`, `BYS_bound` (the y-quantities
of `out_le_G` against the constants), `tele32`, `tele_range`, `bm64` (generic 64-block maxima), `tail_sq64`,
`tail_32_64`, `tl_sum65`, `block_split`, `axisG_summable`, `mm`, `bms_nonneg`, `list_range_sum`, `nat_div_succ`.

Files: `src/R8NYwDefs.lean` (**Mathlib-free, imports `R6Check69` only; your checker imports it**) and
`src/R8NYw.lean` (imports `R8NYwDefs`, `R8NTent`, `R8NPorts`, `R6Check69SoundT`; namespace `F12S.R8.NY`).

**Finding (first): no sine lower bound and no y-table are needed.** At `a = aNB = 1/2 − 1/M`, N1's
`Ycoef_bounds` envelope `Y_i ≤ 1/(2π²a²i²)` is tight to relative `≈ 2.5·10⁻⁷` for EVERY `i ≠ 0`
(`sin(2πai) = ±sin(2πi/M)`, so `sinc(2ai) = O(1/(aM))`). So `y` is handled in closed form with ONE rational
constant `YE ≥ 1/(2π²aNB²)` (from `piLoN/piDen`), and all y-quantities of `out_le_G` are rational constants.

Definitions in `R8NYwDefs` (namespace `F12S.R8.NYw`, `NQ = ℕ × ℕ` as in `R6Check69`, value `qv`):

    def YE : NQ := (piDen * piDen * 16000000 * 16000000, piLoN * piLoN * 2 * 7999999 * 7999999)   -- ≥ 1/(2π²aNB²)
    def yUb (n : ℕ) : NQ := (YE.1, YE.2 * n * n)                 -- Y_i ≤ yUb |i| for every i ≠ 0
    def VY : NQ := (16000001, 24000000)                         -- = Σ_{i≠0} Y_i = 1 − 2aNB/3 exactly
    def KY : NQ := (6 * YE.1, YE.2)                             -- ≥ Σ_{i≠0} √|i| Y_i
    def VP : NQ := (4 * YE.1, 129 * YE.2)                       -- ≥ 2 Σ_{i≥65} Y_i
    def BY : NQ := (YE.1, 2112 * YE.2)                          -- ≥ blockMaxSum Y 64
    def BYS : NQ := (<D-grid sum over the first 256 blocks + tail>, D * YE.2) -- ≥ blockMaxSum (√|i|·Y) 64
    -- x side at I = 64 from a round-6 table `t : Tab69` (blocks of 64 = two 32-blocks of `t.bm`, `t.bms`):
    def up64U (t : Tab69) : NQ    -- 2 (Σ (t.xs.drop 64))/D + 2K/4096
    def bm64U (t : Tab69) : NQ    -- Σ_{b<63} max(bm[2b+1], bm[2b+2])/D + K/(64·4065)
    def bms64U (t : Tab69) : NQ   -- Σ_{b<63} max(bms[2b+1], bms[2b+2])/D² + K/(32·63)
    (K = ipi2·hd/hn as in round 6's `massU`.)

Theorems in `R8NYw` (`aNB`, `Ycoef`, `outExG`, `axisExG`, `EvenW`, `RowNB` from `R8Defs`):

    theorem aNB_eq : aNB = (7999999 : ℝ) / 16000000
    theorem yw_zero : Ycoef aNB 0 = 2 * aNB / 3
    theorem yw_le {i : ℤ} (hi : i ≠ 0) : Ycoef aNB i ≤ ((qv (yUb i.natAbs) : ℚ) : ℝ)
    theorem yw_tsum : ∑' i : ℤ, Ycoef aNB i = 1
    theorem base_eq (r : RowNB) :
        r.base = r.S * ((r.w + ∑' j : ℤ, if j = 0 then 0 else r.xw j) - r.w * (2 * aNB / 3))
    -- x side (round 6's `TailTab` facts of the table; `tab_mass`, `tab_mom` of round 6 give Ux, Hx unchanged)
    theorem tab_up64 (f : TailTab sq t) (hhn : 0 < t.hn) (hhd : 0 < t.hd) :
        2 * ∑' j : ℕ, |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) ((64 : ℤ) + 1 + j)| ≤ ((qv (up64U t) : ℚ) : ℝ)
    theorem tab_bm64  (same hypotheses) : blockMaxSum (fun j => |coef (wn/wd) (hn/hd) j|) 64 ≤ qv (bm64U t)
    theorem tab_bms64 (same + hsq : sqOK sq = true) :
        blockMaxSum (fun j => √|j| * |coef (wn/wd) (hn/hd) j|) 64 ≤ qv (bms64U t)
    -- the out conjunct (out_le_G at I = 64, y in closed form; every x-quantity an explicit real parameter)
    theorem out_NB {x : ℤ → ℝ} (hx : EvenW x) {Z₀ : ℕ} (hZ0 : 0 < Z₀) {A1 V3 UX HX UP BX BXS : ℝ}
        (hA1 : (Z₀ : ℝ) ^ (-(1 / 4 : ℝ)) ≤ A1) (hV3 : ((64 : ℝ) ^ 3 / (4 * (Z₀ : ℝ) ^ 2)) ^ (1 / 6 : ℝ) ≤ V3)
        (hUX : ∑' j : ℤ, (if j = 0 then 0 else x j) ≤ UX)
        (hHX : ∑' j : ℤ, (if j = 0 then 0 else Real.sqrt |(j : ℝ)| * x j) ≤ HX)
        (hUP : 2 * ∑' j : ℕ, x ((64 : ℤ) + 1 + j) ≤ UP) (hBX : blockMaxSum x 64 ≤ BX)
        (hBXS : blockMaxSum (fun j => Real.sqrt |(j : ℝ)| * x j) 64 ≤ BXS) {Z : ℕ} {R : ℤ} (hZ : Z₀ ≤ Z)
        (hR : IsCoprime R (Z : ℤ)) :
        outExG x (Ycoef aNB) Z₀ 64 Z R ≤
          (2 * A1 * (2 * BX * qKY + 2 * BXS * qVY) + V3 * UP * qVY) + (2 * A1 * (2 * qBY * HX + 2 * qBYS * UX) + V3 * qVP * UX)
      (qKY = ((qv KY : ℚ) : ℝ) etc.)
    -- the axis conjunct: round 6's `axis_le'` ported to EvenW weights (YOUR type `axis_le_G`, taken over by me:
    -- do not prove it yourself), then the y-side in closed form
    theorem axis_le_G {Z Z₀ : ℕ} {R : ℤ} (x y : ℤ → ℝ) (hx : EvenW x) (hy : EvenW y) (hZ : Z₀ ≤ Z) (hZ0 : 0 < Z₀)
        (hR : IsCoprime R (Z : ℤ)) (s : ℝ) :
        axisExG x y s Z R ≤ y 0 * ∑' j : ℤ, (if j = 0 then 0 else x j * max 0 (√(|j|/Z₀) − s)) +
                            x 0 * ∑' i : ℤ, (if i = 0 then 0 else y i * max 0 (√(|i|/Z₀) − s))
    theorem axisY_NB {Z₀ N0 : ℕ} (hZ0 : 0 < Z₀) {s q : ℝ} (hs : 0 ≤ s) (hN : (N0 : ℝ) ≤ s ^ 2 * Z₀) (hq : 0 ≤ q)
        (hq1 : 1 ≤ q ^ 2 * (((N0 : ℝ) + 1) * Z₀)) :
        ∑' i : ℤ, (if i = 0 then 0 else Ycoef aNB i * max 0 (√(|i|/Z₀) − s)) ≤ 6 * qYE * q

So `budget`'s out conjunct follows from `out_NB` with your table bounds (round 6 `tab_mass`, `tab_mom`; my
`tab_up64`, `tab_bm64`, `tab_bms64`) and your A1/V3 certificates; the axis conjunct from `axis_le_G` +
`yw_zero` + your x-side axis sum (round 6's `axU_ge`) + `axisY_NB` (choose `N0 = ⌊s²Z₀⌋` with a rational `s`
lower bound, and `q` a rational upper bound of `1/√((N0+1)Z₀)`). Degenerate values tested: `i = 0` (exact,
separate), `N0 = 0` (`Σ i^{-3/2} ≤ 3`), small `Z₀` (only `0 < Z₀` used), `s = 0`.

## Leg N1 `R8NTent` (group T): DONE (20:30 UTC); statements as frozen, no primed form

**FOR BUILDER A:** all five statements of group T are used exactly as in `sketch/round8/R8Layer.lean` (namespace
`F12S.R8`); no primed form is needed. Tested before proving: `i = 0` (`Y_0 = 2a/3 = ∫(1−|t|/a)₊²`), `g = 1`, `β ∈ ℤ`
(no effect: the sum is over a full translate), `a → 0⁺`, and `a = 1/2` in `Ycoef_bounds` (true with equality:
`sinc(i) = 0` gives `Y_i = 2/(π²i²) = 1/(2π²a²i²)`). Excluding `a = 1/2` from the other three is right for the
proof route (the circle argument needs the rescaled radius `a/g < 1/2`); it loses nothing at `aNB`.

    theorem alias_sum (g : ℕ) (hg : 1 ≤ g) {a : ℝ} (ha : 0 < a) (ha2 : a < 1 / 2) (β : ℝ) (i : ℤ) :
        HasSum (fun s : ℤ => Hs a (β + s / g) * Hs a (i - β - s / g) / g) (Ycoef a i)
    theorem Ycoef_bounds {a : ℝ} (ha : 0 < a) (ha2 : a ≤ 1 / 2) {i : ℤ} (hi : i ≠ 0) :
        0 ≤ Ycoef a i ∧ Ycoef a i ≤ 1 / (2 * π ^ 2 * a ^ 2 * (i : ℝ) ^ 2)
    theorem Ycoef_hasSum {a : ℝ} (ha : 0 < a) (ha2 : a < 1 / 2) : HasSum (Ycoef a) 1
    theorem xw_evenW {w h : ℝ} (hh : 0 < h) : EvenW (fun j => |coef w h j|)
    theorem yw_evenW {a : ℝ} (ha : 0 < a) (ha2 : a < 1 / 2) : EvenW (Ycoef a)

Imports `R8Defs`, `R8SFcut` (Lemma F (i) and `tent_ft`), `R6Costs` (`sqrt_coef_summable`).

Proofs: `Ycoef_hasSum` by Poisson summation for the squared tent; `alias_sum` from Lemma F (i) at radius `a/g`,
integrated against the tent (dominated convergence). Our own names (no sketch name redefined): `tent2T` (def),
`tent2C` (def), `sincR_sq`, `sincR_neg`, `Ycoef_eq`, `tent2T_neg`, `Ycoef_nonneg`, `Ycoef_neg`, `Ycoef_summable`,
`tent2_cos_integral`, `tent2_ft`, `tent2C_out`, `tent2C_ft`, `round_small`.

Compile: `R8NTent` 405 lines, sha256 `9a54e8cd61c2386d`, exit 0, 14.3 s (20:29:47 UTC), 6.6 GB.
`R8NCheckTent` (7 lines, sha256 `5f6e2aa042319b30`), exit 0, 5.7 s: all five depend on
`[propext, Classical.choice, Quot.sound]`. No `sorry` or forbidden keyword. Two failed compiles before.


## Leg S4 `R8SFcut` (Lemma F): DONE, (i) and (ii) (19:53 UTC)

**FOR BUILDER E:** `hFi` is `F12S.R8.S.hFi_026`, your type verbatim (also general `a₀`: `lemmaF_i_ex`).
Deviation (both parts): `a₀ < 1/2` instead of `≤ 1/2`; nothing else changed.

    theorem lemmaF_i {a₀ : ℝ} (ha : 0 < a₀) (ha2 : a₀ < 1 / 2) (lam y : ℝ) :
        HasSum (fun j : ℤ => ((a₀ * sinc2 (a₀ * (j - lam)) : ℝ) : ℂ) * ee (j * y))
          ((cutL a₀ y : ℂ) * ee (lam * (y - round y)))
    theorem lemmaF_i_ex (a₀ : ℝ) (ha : 0 < a₀) (ha2 : a₀ < 1 / 2) (lam : ℝ) :
        ∃ cf : ℤ → ℝ, (∀ j, 0 ≤ cf j) ∧ HasSum cf 1 ∧ ∀ y : ℝ,
          HasSum (fun j : ℤ => ((cf j : ℝ) : ℂ) * ee ((j : ℝ) * y)) ((cutL a₀ y : ℂ) * ee (lam * (y - round y)))
    theorem hFi_026 : <hFi of NOTES-E, a₀ = 26/1000, verbatim>

Proof of (i): Poisson summation (`Real.tsum_eq_tsum_fourier_of_rpow_decay_of_summable`) for the tent times `e(λt)`;
exported helpers `sinc2` (def), `sinc2_nonneg`, `sinc2_neg`, `sinc2_le_inv`, `tent_cos_integral`, `tent_ft`, `tentC`
(def), `tentC_ft`, `coef_summable`, `tentC_tsum`, `fourier_ee`. Added import `Mathlib.Analysis.Fourier.PoissonSummation`.

Compile: `R8SFcut` 859 lines, sha256 `69aeabd4d6ee8323`, exit 0, 29.6 s (19:52:29 UTC), 6.7 GB.
`R8SCheckFcut` (5 lines, sha256 `d1c840aa47eb88c6`), exit 0, 5.0 s: `lemmaF_i`, `lemmaF_i_ex`, `hFi_026`, `lemmaF_ii`
depend on `[propext, Classical.choice, Quot.sound]`. No `sorry`/forbidden keywords. Three failed compiles before.

### (ii), 19:42 UTC

**Exported (namespace `F12S.R8.S`, file `src/R8SFcut.lean`, imports `R8SDefs`, `R6Trap`, `Tent`; no sketch states
Lemma F, so all names are ours):**

    noncomputable def cutL (a₀ y : ℝ) : ℝ := max 0 (1 - distInt y / a₀)          -- Λ(y) = (1 − ‖y‖/a₀)₊
    noncomputable def fejAvg (T : ℕ) (kc : ℤ) (g : ℤ → ℝ) : ℝ :=
      ∑ k ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), (((T : ℝ) - |(k : ℝ)|) / (T : ℝ) ^ 2) * g (kc + k)
    noncomputable def fejK (T : ℕ) (z : ℝ) : ℝ := ‖∑ i ∈ range T, ee (z * i)‖ ^ 2 / (T : ℝ) ^ 2

    theorem lemmaF_ii {a₀ δ β₀ f₀ : ℝ} {Q₁ T : ℕ} (ha : 0 < a₀) (ha2 : a₀ < 1 / 2) (hQ : 1 ≤ Q₁) (hδ : 0 < δ)
        (hsp : ∀ q : ℕ, 1 ≤ q → q ≤ Q₁ → δ < distInt ((q : ℝ) * β₀)) (hT : 1 ≤ T) (kc : ℤ) :
        a₀ - π ^ 2 / 6 * a₀ * (1 / (T * δ)) ^ 2 - 1 / (3 * a₀ * (Q₁ : ℝ) ^ 2) * (1 + π ^ 2 / 4 * (1 / (T * δ)) ^ 2) ≤
          fejAvg T kc (fun k => cutL a₀ (β₀ * k + f₀))

Also: `cutL_eq_trap : cutL a₀ y = trap a₀ a₀ y` (so round 6's `trap_hasSum`, `coef a₀ a₀` give (i) at λ = 0),
`fejK_le_one`, `fejK_le_dist` (`fejK T z ≤ 1/(4T²‖z‖²)`), `fej_char` (the Fejér average of `e(zk)` is `fejK T z`),
`pack_far`, `pack_near` (packing on the circle), `distInt_neg`, `distInt_sub_le`, `odd_hasSum`.
Deviation: `a₀ < 1/2` (the text allows `a₀ ≤ 1/2`; T2 uses .026).

Compile: `R8SFcut` 615 lines, sha256 `f7be3e9496d44628`, exit 0, 29.4 s (19:42:09 UTC), 6.7 GB. No `sorry`.
