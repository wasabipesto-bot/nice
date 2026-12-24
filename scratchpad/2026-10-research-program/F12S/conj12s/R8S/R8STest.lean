import R8SVanish
import R6Final

/-!
# Round 8, leg S7: T1 `test_sep` (heavy-seven §2 with divisor-ranks §1 (1)) (`R8STest`)

Proved as `test_sep'` (see `NOTES-A.md`): the frozen statement plus `2 < f·M55` (the frozen form is false for small
`f`) and, until leg S3 is DONE (rule 3), the block and central estimates of (1) for the mixed modes as the explicit
hypothesis `S3Est` (defined here; name in no sketch).
-/

namespace F12S.R8.S

open Real Finset F12S F12S.R6 Lumen.Address

/-! ## The block and central estimates of divisor-ranks (1) (leg S3's statement, used as a hypothesis) -/

/-- the constants of (1): `A = a^{1/4}`, `V = (a²L³/4)^{1/6}`, `U = min(V, (a³L⁶/27)^{1/8})`, `L = 80` -/
noncomputable def cA (a : ℝ) : ℝ := a ^ ((1 : ℝ) / 4)
noncomputable def cV (a : ℝ) : ℝ := (a ^ 2 * 80 ^ 3 / 4) ^ ((1 : ℝ) / 6)
noncomputable def cU (a : ℝ) : ℝ := min (cV a) ((a ^ 3 * 80 ^ 6 / 27) ^ ((1 : ℝ) / 8))

/-- S3 (divisor-ranks §1 (1), rank lemma, central block `1 ≤ |l| ≤ 40` and outer blocks of length 80): for every
modulus `Z` with `1/Z ≤ a` and unit `R`, the mixed modes `(l, n)` (`l` cell index, `n` address index) cost at most
the last three terms of (1), with the series at their finite upper values. The cost of a mode is its weight
`x_n·y_l` times `min(1/√r, A·(l² + n²)^{1/4})` (= `1/√r` for a non-small mode) -/
def S3Est (w h p c a : ℝ) : Prop :=
  ∀ (Z : ℕ) (R : ℤ), 0 < Z → IsCoprime R (Z : ℤ) → 1 / (Z : ℝ) ≤ a →
    Summable (fun ij : ℤ × ℤ => if ij.1 ≠ 0 ∧ ij.2 ≠ 0 then |coef w h ij.2| * |coef p c ij.1| *
        min (1 / Real.sqrt (rN Z R ij.1 ij.2)) (cA a * ((ij.1 : ℝ) ^ 2 + (ij.2 : ℝ) ^ 2) ^ ((1 : ℝ) / 4)) else 0) ∧
    ∑' ij : ℤ × ℤ, (if ij.1 ≠ 0 ∧ ij.2 ≠ 0 then |coef w h ij.2| * |coef p c ij.1| *
        min (1 / Real.sqrt (rN Z R ij.1 ij.2)) (cA a * ((ij.1 : ℝ) ^ 2 + (ij.2 : ℝ) ^ 2) ^ ((1 : ℝ) / 4)) else 0) ≤
      2 * cA a * (CU w h p c + 2 * (b0U p c * u1U w h + b1U p c * uU w h)) + cU a * uU w h * uU p c +
        (cV a - cU a) * uU w h * (b2 p c + 2 * b0U p c)

/-! ## The finite upper values of `u`, `u₁` -/

lemma xc_eq (a h : ℝ) (hh : 0 < h) {n : ℕ} (hn : 1 ≤ n) : xc a h n = |coef a h (n : ℤ)| := by
  have hn' : ((n : ℤ) : ℤ) ≠ 0 := by exact_mod_cast (by omega : n ≠ 0)
  have hnR : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hpos : (0 : ℝ) < π ^ 2 * h * (n : ℝ) ^ 2 := by positivity
  unfold xc coef
  rw [if_neg hn']
  simp only [Int.cast_natCast]
  rw [abs_div, abs_of_pos hpos]

lemma sum_xc_eq (a h : ℝ) (hh : 0 < h) (N : ℕ) :
    ∑ k ∈ range N, 2 * xc a h (k + 1) = 2 * ∑ j ∈ Icc (1 : ℕ) N, |coef a h (j : ℤ)| := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [sum_range_succ, ih, sum_Icc_succ_top (by omega), mul_add, xc_eq a h hh (by omega)]

lemma sum_sxc_eq (a h : ℝ) (hh : 0 < h) (N : ℕ) :
    ∑ k ∈ range N, 2 * Real.sqrt ((k + 1 : ℕ) : ℝ) * xc a h (k + 1) =
      2 * ∑ j ∈ Icc (1 : ℕ) N, Real.sqrt |((j : ℤ) : ℝ)| * |coef a h (j : ℤ)| := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [sum_range_succ, ih, sum_Icc_succ_top (by omega), mul_add, xc_eq a h hh (by omega)]
    push_cast
    rw [abs_of_nonneg (by positivity : (0 : ℝ) ≤ (N : ℝ) + 1)]
    ring

lemma u_le_uU {a h : ℝ} (hh : 0 < h) :
    ∑' n : ℤ, (if n = 0 then 0 else |coef a h n|) ≤ uU a h := by
  have := U_le (w := a) hh 4096 (by norm_num)
  have e : uU a h = 2 * ∑ j ∈ Icc (1 : ℕ) 4096, |coef a h (j : ℤ)| + 2 / (π ^ 2 * h * ((4096 : ℕ) : ℝ)) := by
    unfold uU; rw [sum_xc_eq a h hh 4096]; push_cast; ring
  rw [e]; exact this

lemma u1_le_u1U {a h : ℝ} (hh : 0 < h) :
    ∑' n : ℤ, (if n = 0 then 0 else Real.sqrt |(n : ℝ)| * |coef a h n|) ≤ u1U a h := by
  rw [even_split (fun n : ℤ => Real.sqrt |(n : ℝ)| * |coef a h n|)
    (fun n => by simp only [Int.cast_neg, abs_neg, coef_even]) (fun n => by positivity)
    (sqrt_coef_summable hh) 4096]
  have ht := (coef_tails (w := a) hh 4096 (by norm_num)).2
  rw [sqrt4096] at ht
  have e : u1U a h = 2 * ∑ j ∈ Icc (1 : ℕ) 4096, Real.sqrt |((j : ℤ) : ℝ)| * |coef a h (j : ℤ)| +
      4 / (π ^ 2 * h * 64) := by
    unfold u1U; rw [sum_sxc_eq a h hh 4096]
  rw [e]
  linarith

/-! ## `1 − P` as a Fourier series, and the product -/

/-- the coefficients of `1 − P`: `1 − p` at 0, `−P̂(l)` otherwise -/
noncomputable def Pt (p c : ℝ) (l : ℤ) : ℝ := (if l = 0 then 1 else 0) - coef p c l

lemma Pt_abs (p c : ℝ) (hp1 : p ≤ 1) (l : ℤ) : |Pt p c l| = if l = 0 then 1 - p else |coef p c l| := by
  unfold Pt
  split_ifs with hl
  · subst hl
    have hc0 : coef p c 0 = p := by simp [coef]
    rw [hc0, abs_of_nonneg (by linarith)]
  · rw [zero_sub, abs_neg]

lemma onemP_hasSum {p c : ℝ} (hc : 0 < c) (hp : c ≤ p) (h2 : p + c < 1) (y : ℝ) :
    HasSum (fun l : ℤ => ((Pt p c l : ℝ) : ℂ) * WeylTop.ee ((l : ℝ) * y)) ((1 - trap p c y : ℝ) : ℂ) := by
  have H := (hasSum_ite_eq (0 : ℤ) (1 : ℂ)).sub (trap_hasSum hc hp h2 y)
  convert H using 1
  · funext l
    unfold Pt
    by_cases hl : l = 0
    · subst hl; simp [WeylTop.ee]
    · simp [hl]
  · push_cast; ring

lemma Pt_summable {p c : ℝ} (hc : 0 < c) (hp1 : p ≤ 1) : Summable (fun l : ℤ => |Pt p c l|) := by
  refine Summable.of_nonneg_of_le (fun _ => abs_nonneg _) (fun l => ?_)
    ((hasSum_ite_eq (0 : ℤ) (1 : ℝ)).summable.add (coef_summable (w := p) hc))
  rw [Pt_abs p c hp1]
  split_ifs with hl
  · subst hl
    have hc0 : coef p c 0 = p := by simp [coef]
    rw [hc0]; linarith [neg_le_abs p]
  · rw [zero_add]

/-- the product series of `U(V)·(1 − P(Y))` over modes `(l, n)` -/
lemma fourier_product1 {w h p c : ℝ} (hh : 0 < h) (hw : h ≤ w) (h1 : w + h < 1) (hc : 0 < c) (hp : c ≤ p)
    (h2 : p + c < 1) (V Y : ℝ) :
    HasSum (fun ij : ℤ × ℤ => ((Pt p c ij.1 * coef w h ij.2 : ℝ) : ℂ) *
        WeylTop.ee ((ij.1 : ℝ) * Y + (ij.2 : ℝ) * V))
      ((trap w h V * (1 - trap p c Y) : ℝ) : ℂ) := by
  have HP := onemP_hasSum hc hp h2 Y
  have HW := trap_hasSum hh hw h1 V
  have hnP : Summable (fun n : ℤ => ‖((Pt p c n : ℝ) : ℂ) * WeylTop.ee ((n : ℝ) * Y)‖) :=
    (Pt_summable hc (by linarith)).congr (fun n => by rw [norm_mul, WeylTop.norm_ee, mul_one, Complex.norm_real,
      Real.norm_eq_abs])
  have hnW : Summable (fun n : ℤ => ‖((coef w h n : ℝ) : ℂ) * WeylTop.ee ((n : ℝ) * V)‖) :=
    (coef_summable hh).congr (fun n => by rw [norm_mul, WeylTop.norm_ee, mul_one, Complex.norm_real,
      Real.norm_eq_abs])
  have H := hasSum_mul_gen (fun n : ℤ => ((Pt p c n : ℝ) : ℂ) * WeylTop.ee ((n : ℝ) * Y))
    (fun n : ℤ => ((coef w h n : ℝ) : ℂ) * WeylTop.ee ((n : ℝ) * V)) HP HW hnP hnW
  convert H using 1
  · funext ij
    rw [WeylTop.ee_add]
    push_cast
    ring
  · push_cast; ring

/-! ## Projection on a line `(l₀, n₀)` (XII15 Lemma E) -/

/-- the modes on the line `n·l₀ − l·n₀ = 0` sum to the projection integral -/
lemma line2_hasSum {w h p c : ℝ} (hh : 0 < h) (hw : h ≤ w) (h1 : w + h < 1) (hc : 0 < c) (hp : c ≤ p)
    (h2 : p + c < 1) (l₀ n₀ : ℤ) (V Y : ℝ) :
    HasSum (fun ij : ℤ × ℤ => if ij.2 * l₀ - ij.1 * n₀ = 0 then
        ((Pt p c ij.1 * coef w h ij.2 : ℝ) : ℂ) * WeylTop.ee ((ij.1 : ℝ) * Y + (ij.2 : ℝ) * V) else 0)
      ((∫ s in (0 : ℝ)..1, trap w h (V + l₀ * s) * (1 - trap p c (Y - n₀ * s)) : ℝ) : ℂ) := by
  set F : ℤ × ℤ → ℝ → ℂ := fun ij s =>
    ((Pt p c ij.1 * coef w h ij.2 : ℝ) : ℂ) * WeylTop.ee ((ij.1 : ℝ) * (Y - n₀ * s) + (ij.2 : ℝ) * (V + l₀ * s))
    with hF
  have hbs : Summable (fun ij : ℤ × ℤ => |Pt p c ij.1| * |coef w h ij.2|) :=
    summable_prod_abs (Pt p c) (coef w h) (Pt_summable hc (by linarith)) (coef_summable hh)
  have hnorm : ∀ ij s, ‖F ij s‖ = |Pt p c ij.1| * |coef w h ij.2| := by
    intro ij s
    simp only [hF, norm_mul, WeylTop.norm_ee, mul_one, Complex.norm_real, Real.norm_eq_abs, abs_mul]
  have H := intervalIntegral.hasSum_integral_of_dominated_convergence (μ := MeasureTheory.volume)
    (a := 0) (b := 1) (F := F)
    (f := fun s => ((trap w h (V + l₀ * s) * (1 - trap p c (Y - n₀ * s)) : ℝ) : ℂ))
    (fun ij _ => |Pt p c ij.1| * |coef w h ij.2|)
    (fun ij => by
      apply Continuous.aestronglyMeasurable
      simp only [hF]; unfold WeylTop.ee; fun_prop)
    (fun ij => Filter.Eventually.of_forall (fun s _ => le_of_eq (hnorm ij s)))
    (Filter.Eventually.of_forall (fun s _ => hbs))
    intervalIntegrable_const
    (Filter.Eventually.of_forall (fun s _ => fourier_product1 hh hw h1 hc hp h2 (V + l₀ * s) (Y - n₀ * s)))
  rw [intervalIntegral.integral_ofReal] at H
  convert H using 1
  funext ij
  simp only [hF]
  rw [intervalIntegral.integral_const_mul]
  have e : ∀ s : ℝ, (ij.1 : ℝ) * (Y - n₀ * s) + (ij.2 : ℝ) * (V + l₀ * s) =
      ((ij.1 : ℝ) * Y + (ij.2 : ℝ) * V) + ((ij.2 * l₀ - ij.1 * n₀ : ℤ) : ℝ) * s := by
    intro s; push_cast; ring
  simp only [e]
  rw [ee_integral]
  split_ifs <;> simp

/-- the mean of a trapezoid along `s ↦ V + k·s`, `k ≠ 0` -/
lemma trap_line_mean {w h : ℝ} (hh : 0 < h) (hw : h ≤ w) (h1 : w + h < 1) {k : ℤ} (hk : k ≠ 0) (V : ℝ) :
    ∫ s in (0 : ℝ)..1, trap w h (V + k * s) = w := by
  have hkR : (k : ℝ) ≠ 0 := Int.cast_ne_zero.mpr hk
  have e : ∀ s : ℝ, V + k * s = (k : ℝ) * s + V := fun s => by ring
  simp only [e]
  rw [intervalIntegral.integral_comp_mul_add (fun x => trap w h x) hkR]
  have hi : ∀ t₁ t₂ : ℝ, IntervalIntegrable (trap w h) MeasureTheory.volume t₁ t₂ :=
    fun t₁ t₂ => (trap_continuous w h).intervalIntegrable t₁ t₂
  rw [show (k : ℝ) * 1 + V = ((k : ℝ) * 0 + V) + k • (1 : ℝ) by rw [zsmul_eq_mul]; ring,
    (trap_periodic w h).intervalIntegral_add_zsmul_eq _ _ hi, trap_period_integral hh hw h1, smul_eq_mul,
    zsmul_eq_mul]
  field_simp

/-- XII15 Lemma E for `U·(1 − P)`: the projection on a line off the axes is at least `w − p` -/
lemma proj_lower2 {w h p c : ℝ} (hh : 0 < h) (hw : h ≤ w) (h1 : w + h < 1) (hc : 0 < c) (hp : c ≤ p)
    (h2 : p + c < 1) {l₀ n₀ : ℤ} (hl₀ : l₀ ≠ 0) (hn₀ : n₀ ≠ 0) (V Y : ℝ) :
    w - p ≤ ∫ s in (0 : ℝ)..1, trap w h (V + l₀ * s) * (1 - trap p c (Y - n₀ * s)) := by
  have hU : ∫ s in (0 : ℝ)..1, trap w h (V + l₀ * s) = w := trap_line_mean hh hw h1 hl₀ V
  have hP : ∫ s in (0 : ℝ)..1, trap p c (Y - n₀ * s) = p := by
    have := trap_line_mean hc hp h2 (neg_ne_zero.mpr hn₀) Y
    simp only [Int.cast_neg, neg_mul, ← sub_eq_add_neg] at this
    exact this
  have cU : Continuous (fun s : ℝ => trap w h (V + l₀ * s)) :=
    (trap_continuous w h).comp (continuous_const.add (continuous_const.mul continuous_id))
  have cP : Continuous (fun s : ℝ => trap p c (Y - n₀ * s)) :=
    (trap_continuous p c).comp (continuous_const.sub (continuous_const.mul continuous_id))
  have hle : ∫ s in (0 : ℝ)..1, (trap w h (V + l₀ * s) - trap p c (Y - n₀ * s)) ≤
      ∫ s in (0 : ℝ)..1, trap w h (V + l₀ * s) * (1 - trap p c (Y - n₀ * s)) := by
    apply intervalIntegral.integral_mono_on (by norm_num) ((cU.sub cP).intervalIntegrable _ _)
      ((cU.mul (continuous_const.sub cP)).intervalIntegrable _ _)
    intro s _
    have hu := trap_range w h (V + l₀ * s)
    have hpp := trap_range p c (Y - n₀ * s)
    show trap w h (V + l₀ * s) - trap p c (Y - n₀ * s) ≤ trap w h (V + l₀ * s) * (1 - trap p c (Y - n₀ * s))
    rw [mul_sub, mul_one]
    have := mul_le_of_le_one_left hpp.1 hu.2
    linarith
  rw [intervalIntegral.integral_sub (cU.intervalIntegrable _ _) (cP.intervalIntegrable _ _), hU, hP] at hle
  exact hle

/-! ## A unit `R` modulo `Z` -/

/-- an `R` with `R·x² ≡ g (mod m)` that is a unit modulo `Z` (heavy-seven §2: "R is odd since N is even"; for
general `m` the parity is fixed by shifting `R` by `N = m/g`) -/
lemma exists_R_unit {m x Z : ℕ} (hm : 0 < m) (hg : gN m x = 1 ∨ gN m x = 4 ∨ gN m x = 7) (hZm : Z ∣ m)
    (h7 : gN m x = 7 → ¬ 7 ∣ Z) :
    ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)] ∧ IsCoprime R (Z : ℤ) := by
  obtain ⟨R₀, hR₀⟩ := inverse m x
  have hgm : gN m x ∣ m := Nat.gcd_dvd_left _ _
  have hgx : gN m x ∣ x ^ 2 := Nat.gcd_dvd_right _ _
  obtain ⟨N, hN⟩ := hgm
  obtain ⟨y, hy⟩ := hgx
  have hNx : (m : ℤ) ∣ (N : ℤ) * (x : ℤ) ^ 2 := ⟨y, by
    have h1 : (x : ℤ) ^ 2 = gN m x * y := by exact_mod_cast hy
    have h2 : (m : ℤ) = gN m x * N := by exact_mod_cast hN
    rw [h1, h2]; ring⟩
  -- the key: any prime dividing R and Z divides g
  have hpg : ∀ (R : ℤ), R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)] → ∀ p : ℕ, p.Prime → (p : ℤ) ∣ R → p ∣ Z →
      p ∣ gN m x := by
    intro R hR p hp hpR hpZ
    have h1 : (p : ℤ) ∣ (m : ℤ) := by exact_mod_cast dvd_trans hpZ hZm
    have h2 : (p : ℤ) ∣ R * (x : ℤ) ^ 2 - gN m x := dvd_trans h1 (Int.ModEq.dvd hR.symm)
    have h3 : (p : ℤ) ∣ (gN m x : ℤ) := by
      have := dvd_sub (dvd_mul_of_dvd_left hpR ((x : ℤ) ^ 2)) h2
      simpa using this
    exact_mod_cast h3
  have hcop : ∀ R : ℤ, R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)] → (gN m x = 4 → ¬ 2 ∣ R) →
      IsCoprime R (Z : ℤ) := by
    intro R hR hodd
    rw [Int.isCoprime_iff_gcd_eq_one]
    show Nat.gcd R.natAbs Z = 1
    apply Nat.coprime_of_dvd
    intro p hp hpR hpZ
    have hpR' : (p : ℤ) ∣ R := Int.ofNat_dvd_left.mpr hpR
    have hpgx := hpg R hR p hp hpR' hpZ
    rcases hg with h1 | h1 | h1 <;> rw [h1] at hpgx
    · exact hp.one_lt.ne' (Nat.dvd_one.mp hpgx)
    · have hp2 : p = 2 := by
        have := (Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp
          (hp.dvd_of_dvd_pow (show p ∣ 2 ^ 2 by simpa using hpgx))
        exact this
      subst hp2
      exact hodd h1 (by exact_mod_cast hpR')
    · have hp7 : p = 7 := (Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp hpgx
      subst hp7
      exact h7 h1 hpZ
  by_cases hb : gN m x = 4 ∧ 2 ∣ R₀
  · -- then N is odd, and R₀ + N is odd
    have hNodd : ¬ 2 ∣ N := by
      rintro ⟨N', hN'⟩
      -- 8 ∣ m, so v₂(x) = 1 and R₀ is odd
      have h8m : 8 ∣ m := ⟨N', by rw [hN, hb.1, hN']; ring⟩
      have h2x : 2 ∣ x := by
        have : 4 ∣ x ^ 2 := by rw [hy, hb.1]; exact dvd_mul_right _ _
        exact Nat.prime_two.dvd_of_dvd_pow (dvd_trans ⟨2, rfl⟩ this)
      obtain ⟨x', hx'⟩ := h2x
      have hx'odd : ¬ 2 ∣ x' := by
        rintro ⟨x'', hx''⟩
        have : 8 ∣ gN m x := Nat.dvd_gcd h8m ⟨2 * x'' ^ 2, by rw [hx', hx'']; ring⟩
        rw [hb.1] at this; omega
      have h := Int.ModEq.dvd hR₀.symm
      have h8 : (8 : ℤ) ∣ R₀ * (x : ℤ) ^ 2 - 4 := by
        rw [hb.1] at h
        exact dvd_trans (by exact_mod_cast h8m) h
      obtain ⟨R', hR'⟩ := hb.2
      have : (8 : ℤ) ∣ 4 * (2 * (R' * (x' : ℤ) ^ 2) - 1) := by
        have e : R₀ * (x : ℤ) ^ 2 - 4 = 4 * (2 * (R' * (x' : ℤ) ^ 2) - 1) := by
          rw [show (R₀ : ℤ) = 2 * R' by exact_mod_cast hR']; push_cast [hx']; ring
        rw [← e]; exact h8
      obtain ⟨k, hk⟩ := this
      obtain ⟨t, ht⟩ : ∃ t : ℤ, t = R' * (x' : ℤ) ^ 2 := ⟨_, rfl⟩
      rw [← ht] at hk
      clear ht
      omega
    have hRN : (R₀ + N) * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)] := by
      have h1 := Int.ModEq.dvd hR₀
      have h2 : (m : ℤ) ∣ (R₀ * (x : ℤ) ^ 2 - gN m x) + N * (x : ℤ) ^ 2 :=
        dvd_add (by have := dvd_neg.mpr h1; rw [neg_sub] at this; exact this) hNx
      apply Int.ModEq.symm
      rw [Int.modEq_iff_dvd]
      have e : (R₀ + N) * (x : ℤ) ^ 2 - gN m x = (R₀ * (x : ℤ) ^ 2 - gN m x) + N * (x : ℤ) ^ 2 := by ring
      rw [e]; exact h2
    refine ⟨R₀ + N, hRN, hcop _ hRN ?_⟩
    · intro _ h2
      have : (2 : ℤ) ∣ (N : ℤ) := by
        have := dvd_sub h2 (hb.2 : (2 : ℤ) ∣ R₀)
        simpa using this
      exact hNodd (by exact_mod_cast this)
  · refine ⟨R₀, hR₀, hcop _ hR₀ ?_⟩
    intro h4 h2
    exact hb ⟨h4, h2⟩

/-! ## The denominator, `Z`, and the small line -/

/-- the reduced denominator of `q²(l + nR)X/m` is `rN Z R l n` with `Z = m/gcd(m, q²X)` -/
lemma red_eq_rN (m : ℕ) (hm : 0 < m) (q : ℕ) (X R l n : ℤ) :
    Lumen.Projection.red m ((q : ℤ) ^ 2 * (l + n * R) * X) =
      rN (m / Nat.gcd m (q ^ 2 * X.natAbs)) R l n := by
  unfold Lumen.Projection.red rN
  rw [Int.gcd_comm, igcd, igcd]
  have : ((q : ℤ) ^ 2 * (l + n * R) * X).natAbs = q ^ 2 * X.natAbs * (l + n * R).natAbs := by
    simp only [Int.natAbs_mul, Int.natAbs_pow, Int.natAbs_natCast]; ring
  rw [this, div_gcd_mul _ _ _ hm]

/-- an axis vector is never small (R a unit modulo Z) -/
lemma axis_not_small {Z : ℕ} (hZ : 0 < Z) {R : ℤ} (hR : IsCoprime R (Z : ℤ)) (v : ℤ × ℤ)
    (hax : v.1 = 0 ∨ v.2 = 0) (hv0 : v ≠ 0) : ¬ clip Z v < alpha Z R v := by
  intro hv
  have hsq := above_sq hZ (by exact_mod_cast hZ : (0 : ℝ) < Z) R v hv
  have hZ1 : (1 : ℝ) ≤ Z := by exact_mod_cast hZ
  rcases hax with h0 | h0
  · have hv2 : v.2 ≠ 0 := by intro h2; exact hv0 (Prod.ext h0 h2)
    have hax := (axis_den hZ hR hv2).1
    rw [h0] at hsq
    simp only [Int.cast_zero, zero_pow two_ne_zero, zero_add] at hsq
    have hj : (1 : ℝ) ≤ |(v.2 : ℝ)| := by rw [← Int.cast_abs]; exact_mod_cast Int.one_le_abs hv2
    have hr0 : (0 : ℝ) ≤ rN Z R 0 v.2 := Nat.cast_nonneg _
    have h1 : (Z : ℝ) ^ 2 ≤ (rN Z R 0 v.2 : ℝ) ^ 2 * (v.2 : ℝ) ^ 2 := by
      rw [← sq_abs (v.2 : ℝ)]
      have := mul_le_mul hax hax (by positivity) (by positivity)
      nlinarith
    nlinarith
  · have hv1 : v.1 ≠ 0 := by intro h1; exact hv0 (Prod.ext h1 h0)
    have hax := (axis_den hZ hR hv1).2
    rw [h0] at hsq
    simp only [Int.cast_zero, zero_pow two_ne_zero, add_zero] at hsq
    have hj : (1 : ℝ) ≤ |(v.1 : ℝ)| := by rw [← Int.cast_abs]; exact_mod_cast Int.one_le_abs hv1
    have hr0 : (0 : ℝ) ≤ rN Z R v.1 0 := Nat.cast_nonneg _
    have h1 : (Z : ℝ) ^ 2 ≤ (rN Z R v.1 0 : ℝ) ^ 2 * (v.1 : ℝ) ^ 2 := by
      rw [← sq_abs (v.1 : ℝ)]
      have := mul_le_mul hax hax (by positivity) (by positivity)
      nlinarith
    nlinarith

/-- off the line through the small vectors every mode is non-small; the line is off the axes -/
lemma small_line {Z : ℕ} (hZ : 0 < Z) {R : ℤ} (hR : IsCoprime R (Z : ℤ)) :
    ∃ l₀ n₀ : ℤ, l₀ ≠ 0 ∧ n₀ ≠ 0 ∧ ∀ ij : ℤ × ℤ, ij.2 * l₀ - ij.1 * n₀ ≠ 0 →
      alpha Z R ij ≤ clip Z ij := by
  by_cases hs : ∃ v : ℤ × ℤ, v ≠ 0 ∧ clip Z v < alpha Z R v
  · obtain ⟨v, hv0, hv⟩ := hs
    have hv1 : v.1 ≠ 0 := fun h => axis_not_small hZ hR v (Or.inl h) hv0 hv
    have hv2 : v.2 ≠ 0 := fun h => axis_not_small hZ hR v (Or.inr h) hv0 hv
    obtain ⟨L, n₀, c, hL, _, hc0, e1, e2⟩ := prim_dir v.1 v.2 hv1
    have hn₀ : n₀ ≠ 0 := by rintro rfl; rw [mul_zero] at e2; exact hv2 e2
    refine ⟨L, n₀, by exact_mod_cast (by omega : L ≠ 0), hn₀, fun ij hij => ?_⟩
    by_contra hsm
    push_neg at hsm
    have hcol := collinear (Z := Z) (Z₀ := Z) le_rfl hZ R v ij hv hsm
    rw [e1, e2] at hcol
    have : c * (ij.2 * L - ij.1 * n₀) = 0 := by linear_combination hcol
    rcases mul_eq_zero.mp this with h | h
    · exact hc0 h
    · exact hij h
  · refine ⟨1, 1, one_ne_zero, one_ne_zero, fun ij hij => ?_⟩
    push_neg at hs
    have h0 : ij ≠ 0 := by rintro rfl; apply hij; simp
    exact hs ij h0

/-! ## The averaged expansion and the mode bound (heavy-seven §2 "Necessary inequality") -/

/-- the expanded and averaged test sums to zero, every mode is bounded by Lemma C, and the modes on any line
off the axes project to at least `w − p`; collected for a given `R` -/
theorem sep_core {m x E : ℕ} {ε A : ℤ} (hm : 9000000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m)
    (F : ℤ → ℝ) (X : ℤ) (β γ : ℝ) (hF : ∀ k : ℤ, F k = X * ((k : ℝ) * ((k : ℝ) - 1) / 2) + β * k + γ)
    {q T : ℕ} (hq1 : 1 ≤ q) (k₀ : ℤ) (hT : 1 ≤ T)
    (t : ℤ → ℝ) (κ₀ κ₁ d₀ : ℝ) (ht : ∀ j : ℤ, t j = κ₀ + κ₁ * j) (htd : ∀ j : ℤ, |j| < T → |t j| ≤ d₀)
    (hcong : ∀ j : ℤ, |j| < T → ∃ J : ℤ, F (k₀ + q * j) - ε * (x : ℝ) ^ 2 / m - t j = (gN m x : ℝ) * J)
    (hwin : CrossWin m x E ε A F (k₀ - q * ((T : ℤ) - 1)) (k₀ + q * ((T : ℤ) - 1)))
    {w h p c : ℝ} (hh : 0 < h) (hhw : h ≤ w) (hc : 0 < c) (hcp : c ≤ p) (hw1 : w + h < 1) (hp1 : p + c < 1)
    (harc : w + h ≤ ((E : ℝ) - 5) * gN m x / m) (hplat : d₀ + 2 / ((m : ℝ) + 1) ≤ p - c)
    (R : ℤ) (hR : R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)]) (l₀ n₀ : ℤ) (hl₀ : l₀ ≠ 0) (hn₀ : n₀ ≠ 0) :
    ∃ G : ℤ × ℤ → ℂ, ∃ I : ℝ, w - p ≤ I ∧ HasSum G I ∧
      ∀ ij : ℤ × ℤ, ‖G ij‖ ≤ (if ij.2 * l₀ - ij.1 * n₀ = 0 then 0 else
        |Pt p c ij.1| * |coef w h ij.2| *
          Lumen.Fejer.rho T (Lumen.Projection.red m ((q : ℤ) ^ 2 * (ij.1 + ij.2 * R) * X))) := by
  have hm0 : 0 < m := by omega
  have hmpos : (0 : ℝ) < m := by exact_mod_cast hm0
  have hg0 : 0 < gN m x := Nat.gcd_pos_of_pos_left _ hm0
  have hT0 : 0 < T := hT
  choose J hJ using fun j : {j : ℤ // |j| < T} => hcong j.1 j.2
  -- J as a total function
  set J' : ℤ → ℤ := fun j => if hj : |j| < T then J ⟨j, hj⟩ else 0 with hJ'
  have hJ'' : ∀ j : ℤ, |j| < T → F (k₀ + q * j) - ε * (x : ℝ) ^ 2 / m - t j = (gN m x : ℝ) * J' j := by
    intro j hj; simp only [hJ', dif_pos hj]; exact hJ ⟨j, hj⟩
  set cA0 : ℝ := ((A : ℝ) + ((E : ℝ) - 5) / 2) / M m x with hcA0
  set Fq : ℝ → ℝ := fun z => (X : ℝ) * (((k₀ : ℝ) + q * z) * (((k₀ : ℝ) + q * z) - 1) / 2) +
      β * ((k₀ : ℝ) + q * z) + γ with hFq
  set tq : ℝ → ℝ := fun z => κ₀ + κ₁ * z with htq
  set Vf : ℝ → ℝ := fun z => (R : ℝ) * (Fq z - ε * (x : ℝ) ^ 2 / m - tq z) / m - cA0 with hVf
  set Yf : ℝ → ℝ := fun z => Fq z / m + ε * (x : ℝ) ^ 2 / m + tq z / 2 with hYf
  have hFv : ∀ j : ℤ, F (k₀ + q * j) = Fq j := by
    intro j; rw [hF]; simp only [hFq]; push_cast; ring
  have htv : ∀ j : ℤ, t j = tq j := by intro j; rw [ht]
  -- the test vanishes along the progression
  have hzero : ∀ j ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), trap w h (Vf j) * (1 - trap p c (Yf j)) = 0 := by
    intro j hj
    rw [mem_Icc] at hj
    have hj' : |j| < T := abs_lt.mpr ⟨by omega, by omega⟩
    have hV := vanish_prog hwin hm0 hR hh hc harc t htd hplat J' hJ'' j hj'
    have eV : (((R * J' j : ℤ) : ℝ)) / M m x - ((A : ℝ) + ((E : ℝ) - 5) / 2) / M m x = Vf j := by
      simp only [hVf]
      have hJj : ((J' j : ℤ) : ℝ) = (Fq j - ε * (x : ℝ) ^ 2 / m - tq j) / (gN m x : ℝ) := by
        have := hJ'' j hj'
        rw [hFv, htv] at this
        rw [this]; field_simp
      push_cast
      rw [hJj, hcA0, ← gM_real m x]
      field_simp
    have eY : ∃ N : ℤ, shifted m x ε (F (k₀ + q * j)) + t j / 2 = Yf j + N := by
      refine ⟨-(⌊F (k₀ + q * j) / m⌋ + ⌊Int.fract (F (k₀ + q * j) / m) + ε * (x : ℝ) ^ 2 / m⌋), ?_⟩
      simp only [hYf, shifted]
      rw [← hFv, ← htv]
      unfold Int.fract
      push_cast
      ring
    obtain ⟨N, hN⟩ := eY
    rw [eV, hN, trap_add_int] at hV
    exact hV
  -- expansion
  set φ : ℤ → ℂ := fun v => ((((T : ℝ) - |(v : ℝ)|) / (T : ℝ) ^ 2 : ℝ) : ℂ) with hφ
  set cc : ℤ × ℤ → ℝ := fun ij => Pt p c ij.1 * coef w h ij.2 with hcc
  set Φ : ℤ × ℤ → ℝ → ℝ := fun ij z => (ij.1 : ℝ) * Yf z + (ij.2 : ℝ) * Vf z with hΦ
  set F' : ℤ × ℤ → ℂ := fun ij => ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1),
      φ v * ((cc ij : ℂ) * WeylTop.ee (Φ ij v)) with hF'
  have hFsum : HasSum F' 0 := by
    have H := avg_hasSum (Icc (1 - (T : ℤ)) ((T : ℤ) - 1)) φ
      (fun v ij => (cc ij : ℂ) * WeylTop.ee (Φ ij v))
      (fun v => ((trap w h (Vf v) * (1 - trap p c (Yf v)) : ℝ) : ℂ))
      (fun v _ => fourier_product1 hh hhw hw1 hc hcp hp1 (Vf v) (Yf v))
    have h0 : ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1),
        φ v * (((trap w h (Vf v) * (1 - trap p c (Yf v)) : ℝ)) : ℂ) = 0 := by
      apply sum_eq_zero
      intro v hv
      rw [hzero v hv]; simp
    rw [h0] at H
    exact H
  -- the line
  set Iv : ℤ → ℝ := fun v => ∫ s in (0 : ℝ)..1, trap w h (Vf v + l₀ * s) * (1 - trap p c (Yf v - n₀ * s))
    with hIv
  have hline := avg_hasSum (Icc (1 - (T : ℤ)) ((T : ℤ) - 1)) φ
    (fun v (ij : ℤ × ℤ) => if ij.2 * l₀ - ij.1 * n₀ = 0 then
        ((Pt p c ij.1 * coef w h ij.2 : ℝ) : ℂ) * WeylTop.ee ((ij.1 : ℝ) * Yf v + (ij.2 : ℝ) * Vf v) else 0)
    (fun v => ((Iv v : ℝ) : ℂ))
    (fun v _ => line2_hasSum hh hhw hw1 hc hcp hp1 l₀ n₀ (Vf v) (Yf v))
  have hG := hline.sub hFsum
  rw [sub_zero] at hG
  have hφsum : ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), (((T : ℝ) - |(v : ℝ)|) / (T : ℝ) ^ 2) = 1 := by
    have h := tent_one hT0
    unfold Lumen.Fejer.tent at h
    simp only [mul_one, zero_add, ← Complex.ofReal_sum] at h
    exact Complex.ofReal_eq_one.mp h
  have hφ0 : ∀ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), 0 ≤ ((T : ℝ) - |(v : ℝ)|) / (T : ℝ) ^ 2 := by
    intro v hv
    rw [mem_Icc] at hv
    apply div_nonneg _ (by positivity)
    have : |(v : ℝ)| ≤ T := by
      rw [← Int.cast_abs]
      have : |v| ≤ (T : ℤ) := abs_le.mpr ⟨by omega, by omega⟩
      exact_mod_cast this
    linarith
  set Itot : ℝ := ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), (((T : ℝ) - |(v : ℝ)|) / (T : ℝ) ^ 2) * Iv v with hItot
  have hItotC : (∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), φ v * ((Iv v : ℝ) : ℂ)) = ((Itot : ℝ) : ℂ) := by
    simp only [hItot, hφ]; push_cast; rfl
  rw [hItotC] at hG
  refine ⟨_, Itot, ?_, hG, ?_⟩
  · -- the projection on the line is at least w − p at every j
    calc w - p = ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), (((T : ℝ) - |(v : ℝ)|) / (T : ℝ) ^ 2) * (w - p) := by
          rw [← sum_mul, hφsum, one_mul]
      _ ≤ Itot := by
          apply sum_le_sum
          intro v hv
          exact mul_le_mul_of_nonneg_left (proj_lower2 hh hhw hw1 hc hcp hp1 hl₀ hn₀ (Vf v) (Yf v)) (hφ0 v hv)
  · intro ij
    by_cases hl : ij.2 * l₀ - ij.1 * n₀ = 0
    · rw [if_pos hl]
      have e1 : (∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), φ v *
          (if ij.2 * l₀ - ij.1 * n₀ = 0 then ((Pt p c ij.1 * coef w h ij.2 : ℝ) : ℂ) *
            WeylTop.ee ((ij.1 : ℝ) * Yf v + (ij.2 : ℝ) * Vf v) else 0)) = F' ij := by
        simp only [hF', hcc, hΦ]
        apply sum_congr rfl; intro v _; rw [if_pos hl]
      rw [e1, sub_self, norm_zero]
    · rw [if_neg hl]
      have e1 : (∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), φ v *
          (if ij.2 * l₀ - ij.1 * n₀ = 0 then ((Pt p c ij.1 * coef w h ij.2 : ℝ) : ℂ) *
            WeylTop.ee ((ij.1 : ℝ) * Yf v + (ij.2 : ℝ) * Vf v) else 0)) = 0 := by
        apply sum_eq_zero; intro v _; rw [if_neg hl, mul_zero]
      rw [e1, zero_sub, norm_neg]
      -- the mode: a tent average of a quadratic phase, Lemma C
      have hmode : F' ij = (cc ij : ℂ) * Lumen.Fejer.tent T 0 (fun z => WeylTop.ee
          (Lumen.Fejer.phase ((q : ℝ) ^ 2 * (ij.1 + ij.2 * R) * X / m) (Φ ij 1 - Φ ij 0) (Φ ij 0) z)) := by
        simp only [hF', Lumen.Fejer.tent, mul_sum]
        apply sum_congr rfl
        intro v _
        have hpoly : Φ ij v = Lumen.Fejer.phase ((q : ℝ) ^ 2 * (ij.1 + ij.2 * R) * X / m)
            (Φ ij 1 - Φ ij 0) (Φ ij 0) (0 + v) := by
          simp only [hΦ, hYf, hVf, hFq, htq, Lumen.Fejer.phase]
          push_cast
          ring
        rw [hpoly, hφ]
        push_cast
        ring
      rw [hmode, norm_mul, Complex.norm_real, Real.norm_eq_abs, hcc]
      simp only
      rw [abs_mul]
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      obtain ⟨hr, _, _⟩ := Lumen.Projection.reduce hm0 ((q : ℤ) ^ 2 * (ij.1 + ij.2 * R) * X)
      obtain ⟨a, ha, hθ⟩ := Lumen.Projection.reduced_phase hm0 ((q : ℤ) ^ 2 * (ij.1 + ij.2 * R) * X)
      apply Lumen.Fejer.lemmaC _ T hr hT0 a ha
      refine ⟨0, ?_⟩
      rw [Int.cast_zero, add_zero, ← hθ]
      push_cast
      ring

/-! ## Assembly helpers -/

lemma axis1_tsum (f : ℤ → ℝ) :
    ∑' ij : ℤ × ℤ, (if ij.1 = 0 then f ij.2 else 0) = ∑' n, f n := by
  have hinj : Function.Injective (fun n : ℤ => ((0 : ℤ), n)) := fun a b h => (Prod.mk.inj h).2
  have hsupp : Function.support (fun ij : ℤ × ℤ => if ij.1 = 0 then f ij.2 else 0) ⊆
      Set.range (fun n : ℤ => ((0 : ℤ), n)) := by
    intro ij hij
    rw [Function.mem_support] at hij
    split_ifs at hij with h
    · exact ⟨ij.2, Prod.ext h.symm rfl⟩
    · exact absurd rfl hij
  rw [← hinj.tsum_eq hsupp]
  simp

lemma axis1_summable {f : ℤ → ℝ} (hf : Summable f) :
    Summable (fun ij : ℤ × ℤ => if ij.1 = 0 then f ij.2 else 0) := by
  have hinj : Function.Injective (fun n : ℤ => ((0 : ℤ), n)) := fun a b h => (Prod.mk.inj h).2
  have e : ((fun ij : ℤ × ℤ => if ij.1 = 0 then f ij.2 else 0) ∘ fun n : ℤ => ((0 : ℤ), n)) = f := by
    funext n; simp
  refine (hinj.summable_iff (fun ij hij => ?_)).mp (by rw [e]; exact hf)
  split_ifs with h
  · exact absurd ⟨ij.2, Prod.ext h.symm rfl⟩ hij
  · rfl

lemma axis2_tsum (f : ℤ → ℝ) :
    ∑' ij : ℤ × ℤ, (if ij.2 = 0 then f ij.1 else 0) = ∑' n, f n := by
  have hinj : Function.Injective (fun n : ℤ => (n, (0 : ℤ))) := fun a b h => (Prod.mk.inj h).1
  have hsupp : Function.support (fun ij : ℤ × ℤ => if ij.2 = 0 then f ij.1 else 0) ⊆
      Set.range (fun n : ℤ => (n, (0 : ℤ))) := by
    intro ij hij
    rw [Function.mem_support] at hij
    split_ifs at hij with h
    · exact ⟨ij.1, Prod.ext rfl h.symm⟩
    · exact absurd rfl hij
  rw [← hinj.tsum_eq hsupp]
  simp

lemma axis2_summable {f : ℤ → ℝ} (hf : Summable f) :
    Summable (fun ij : ℤ × ℤ => if ij.2 = 0 then f ij.1 else 0) := by
  have hinj : Function.Injective (fun n : ℤ => (n, (0 : ℤ))) := fun a b h => (Prod.mk.inj h).1
  have e : ((fun ij : ℤ × ℤ => if ij.2 = 0 then f ij.1 else 0) ∘ fun n : ℤ => (n, (0 : ℤ))) = f := by
    funext n; simp
  refine (hinj.summable_iff (fun ij hij => ?_)).mp (by rw [e]; exact hf)
  split_ifs with h
  · exact absurd ⟨ij.1, Prod.ext rfl h.symm⟩ hij
  · rfl

/-- `√(m/7)/T ≤ √(M/7)/(fM − 1)` for `m ≥ M`, `T ≥ fm − 1`, `fM > 2` -/
lemma sqrtT_mono {m : ℝ} {f T : ℝ} (hm : M55 ≤ m) (hf : 2 < f * M55) (hT : f * m - 1 ≤ T) :
    Real.sqrt (m / 7) / T ≤ Real.sqrt (M55 / 7) / (f * M55 - 1) := by
  have hM : (0 : ℝ) < M55 := by unfold M55; norm_num
  have hf0 : 0 < f := by
    by_contra h; push_neg at h; nlinarith
  have hfm : f * M55 ≤ f * m := mul_le_mul_of_nonneg_left hm hf0.le
  have hpos : 0 < f * M55 - 1 := by linarith
  have hTp : 0 < T := by linarith
  have h1 : Real.sqrt (m / 7) / T ≤ Real.sqrt (m / 7) / (f * m - 1) :=
    div_le_div_of_nonneg_left (Real.sqrt_nonneg _) (by linarith) hT
  refine h1.trans ?_
  rw [div_le_div_iff₀ (by linarith) hpos]
  set a := Real.sqrt m with ha
  set b := Real.sqrt M55 with hb
  have ha2 : a ^ 2 = m := Real.sq_sqrt (by linarith)
  have hb2 : b ^ 2 = M55 := Real.sq_sqrt hM.le
  have ha0 : 0 ≤ a := Real.sqrt_nonneg _
  have hb0 : 0 ≤ b := Real.sqrt_nonneg _
  have hab : b ≤ a := Real.sqrt_le_sqrt hm
  have hfab : 0 ≤ 1 + f * a * b := by
    have := mul_nonneg (mul_nonneg hf0.le ha0) hb0; linarith
  have key : a * (f * b ^ 2 - 1) ≤ b * (f * a ^ 2 - 1) := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hab) hfab]
  rw [ha2, hb2] at key
  rw [Real.sqrt_div' _ (by norm_num : (0 : ℝ) ≤ 7), Real.sqrt_div' _ (by norm_num : (0 : ℝ) ≤ 7),
    div_mul_eq_mul_div, div_mul_eq_mul_div]
  exact div_le_div_of_nonneg_right key (Real.sqrt_nonneg _)

lemma cA_sq {a : ℝ} (ha : 0 ≤ a) : cA a ^ 2 = Real.sqrt a := by
  unfold cA
  rw [Real.sqrt_eq_rpow, ← Real.rpow_natCast, ← Real.rpow_mul ha]
  norm_num

/-- the axis bound: `1/√r(0, n) ≤ √a·√|n|` -/
lemma axis_cost {Z : ℕ} (hZ : 0 < Z) {R : ℤ} (hR : IsCoprime R (Z : ℤ)) {a : ℝ} (ha : 1 / (Z : ℝ) ≤ a)
    {j : ℤ} (hj : j ≠ 0) :
    1 / Real.sqrt (rN Z R 0 j) ≤ cA a ^ 2 * Real.sqrt |(j : ℝ)| ∧
      1 / Real.sqrt (rN Z R j 0) ≤ cA a ^ 2 * Real.sqrt |(j : ℝ)| := by
  have hZR : (0 : ℝ) < Z := by exact_mod_cast hZ
  have ha0 : 0 ≤ a := le_trans (by positivity) ha
  rw [cA_sq ha0, ← Real.sqrt_mul ha0]
  obtain ⟨h1, h2⟩ := axis_den hZ hR hj
  have hjp : 0 < |(j : ℝ)| := abs_pos.mpr (Int.cast_ne_zero.mpr hj)
  constructor
  · rw [one_div, ← Real.sqrt_inv]
    apply Real.sqrt_le_sqrt
    have hr : (0 : ℝ) < rN Z R 0 j := by exact_mod_cast rN_pos hZ R 0 j
    rw [inv_le_iff_one_le_mul₀ hr]
    have : 1 / (Z : ℝ) * (|(j : ℝ)| * rN Z R 0 j) ≤ a * |(j : ℝ)| * rN Z R 0 j := by
      rw [mul_assoc a]; exact mul_le_mul_of_nonneg_right ha (by positivity)
    have h3 : (1 : ℝ) ≤ 1 / (Z : ℝ) * (|(j : ℝ)| * rN Z R 0 j) := by
      rw [one_div_mul_eq_div, le_div_iff₀ hZR, one_mul]; exact h1
    nlinarith
  · rw [one_div, ← Real.sqrt_inv]
    apply Real.sqrt_le_sqrt
    have hr : (0 : ℝ) < rN Z R j 0 := by exact_mod_cast rN_pos hZ R j 0
    rw [inv_le_iff_one_le_mul₀ hr]
    have : 1 / (Z : ℝ) * (|(j : ℝ)| * rN Z R j 0) ≤ a * |(j : ℝ)| * rN Z R j 0 := by
      rw [mul_assoc a]; exact mul_le_mul_of_nonneg_right ha (by positivity)
    have h3 : (1 : ℝ) ≤ 1 / (Z : ℝ) * (|(j : ℝ)| * rN Z R j 0) := by
      rw [one_div_mul_eq_div, le_div_iff₀ hZR, one_mul]; exact h2
    nlinarith

/-- the non-small bound: `clip Z ≤ A·(l² + n²)^{1/4}` when `1/Z ≤ a` -/
lemma clip_le_cA {Z : ℕ} (hZ : 0 < Z) {a : ℝ} (ha : 1 / (Z : ℝ) ≤ a) (ij : ℤ × ℤ) :
    clip Z ij ≤ cA a * ((ij.1 : ℝ) ^ 2 + (ij.2 : ℝ) ^ 2) ^ ((1 : ℝ) / 4) := by
  unfold clip cA
  apply mul_le_mul_of_nonneg_right _ (Real.rpow_nonneg (by positivity) _)
  have hZR : (0 : ℝ) < Z := by exact_mod_cast hZ
  rw [show -(1 / 4 : ℝ) = -((1 : ℝ) / 4) by ring, Real.rpow_neg hZR.le, ← Real.inv_rpow hZR.le]
  exact Real.rpow_le_rpow (by positivity) (by rw [← one_div]; exact ha) (by norm_num)



/-! ## Pointwise and nonnegativity lemmas for the assembly -/

lemma xc_nonneg (a h : ℝ) (hh : 0 < h) (n : ℕ) : 0 ≤ xc a h n := by unfold xc; positivity

lemma uU_nonneg (a h : ℝ) (hh : 0 < h) : 0 ≤ uU a h := by
  unfold uU
  exact add_nonneg (sum_nonneg (fun n _ => mul_nonneg (by norm_num) (xc_nonneg a h hh _))) (by positivity)

lemma u1U_nonneg (a h : ℝ) (hh : 0 < h) : 0 ≤ u1U a h := by
  unfold u1U
  exact add_nonneg (sum_nonneg (fun n _ => mul_nonneg (by positivity) (xc_nonneg a h hh _))) (by positivity)

lemma yy_nonneg (p c : ℝ) (hc : 0 < c) (i : ℕ) : 0 ≤ yy p c i := by
  unfold yy; split_ifs
  · exact le_refl 0
  · exact xc_nonneg p c hc i
  · positivity

lemma zc_nonneg (p c : ℝ) (hc : 0 < c) (n : ℕ) : 0 ≤ zc p c n := by
  unfold zc
  refine le_trans ?_ (Finset.le_sup' _ (Finset.mem_range.mpr (by norm_num : 0 < 26)))
  exact mul_nonneg (Real.rpow_nonneg (by positivity) _) (yy_nonneg p c hc 0)

lemma CU_nonneg (w h p c : ℝ) (hh : 0 < h) (hc : 0 < c) (hp0 : 0 ≤ p) (hp1 : p ≤ 1) : 0 ≤ CU w h p c := by
  unfold CU
  apply add_nonneg
  · exact mul_nonneg (by norm_num) (sum_nonneg (fun n _ => mul_nonneg (xc_nonneg w h hh _) (zc_nonneg p c hc _)))
  · exact mul_nonneg (mul_nonneg (by positivity) (le_min hp0 (by linarith))) (by positivity)

lemma b0U_nonneg (p c : ℝ) (hc : 0 < c) : 0 ≤ b0U p c := by
  unfold b0U
  refine add_nonneg (sum_nonneg (fun b _ => ?_)) (by positivity)
  exact le_trans (xc_nonneg p c hc _) (Finset.le_sup' (fun l => xc p c (40 + 80 * b + l + 1))
    (Finset.mem_range.mpr (by norm_num : 0 < 80)))

lemma b1U_nonneg (p c : ℝ) (hc : 0 < c) : 0 ≤ b1U p c := by
  unfold b1U
  refine add_nonneg (sum_nonneg (fun b _ => ?_)) (by positivity)
  exact le_trans (mul_nonneg (Real.sqrt_nonneg _) (xc_nonneg p c hc _))
    (Finset.le_sup' (fun l => Real.sqrt ((40 + 80 * b + l + 1 : ℕ) : ℝ) * xc p c (40 + 80 * b + l + 1))
      (Finset.mem_range.mpr (by norm_num : 0 < 80)))

/-- the cost of one off-line mode, split into the four parts of (1) -/
lemma mode_split {Z : ℕ} (hZ0 : 0 < Z) {R : ℤ} (hRc : IsCoprime R (Z : ℤ)) {a : ℝ} (hZa : 1 / (Z : ℝ) ≤ a)
    {w h p c : ℝ} (hw0 : 0 ≤ w) (hp1 : p ≤ 1) {T : ℕ} (hT : 1 ≤ T) {S7 : ℝ}
    (hsq : ∀ r : ℕ, r ≤ Z → Real.sqrt r / T ≤ S7)
    (ij : ℤ × ℤ) (hoff : alpha Z R ij ≤ clip Z ij) (hax : ij ≠ 0) :
    |Pt p c ij.1| * |coef w h ij.2| * Lumen.Fejer.rho T (rN Z R ij.1 ij.2) ≤
      |Pt p c ij.1| * |coef w h ij.2| * S7 +
      (if ij.1 = 0 then (1 - p) * (|coef w h ij.2| * (cA a ^ 2 * Real.sqrt |(ij.2 : ℝ)|)) else 0) +
      (if ij.2 = 0 then w * (|coef p c ij.1| * (cA a ^ 2 * Real.sqrt |(ij.1 : ℝ)|)) else 0) +
      (if ij.1 ≠ 0 ∧ ij.2 ≠ 0 then |coef w h ij.2| * |coef p c ij.1| *
        min (1 / Real.sqrt (rN Z R ij.1 ij.2)) (cA a * ((ij.1 : ℝ) ^ 2 + (ij.2 : ℝ) ^ 2) ^ ((1 : ℝ) / 4)) else 0) := by
  set r := rN Z R ij.1 ij.2 with hr
  have hr0 : 0 < r := rN_pos hZ0 R ij.1 ij.2
  have hrho := Lumen.Fejer.rho_le T r hT hr0
  have hS := hsq r (rN_le (Z := Z) R ij.1 ij.2)
  have hw8 : 0 ≤ |Pt p c ij.1| * |coef w h ij.2| := by positivity
  have hmain := mul_le_mul_of_nonneg_left (hrho.trans (add_le_add le_rfl hS)) hw8
  rw [mul_add] at hmain
  have hp' : 0 ≤ 1 - p := by linarith
  have hcA : 0 ≤ cA a := Real.rpow_nonneg (le_trans (by positivity) hZa) _
  by_cases h1 : ij.1 = 0
  · have h2 : ij.2 ≠ 0 := by intro h2; exact hax (Prod.ext h1 h2)
    rw [if_pos h1, if_neg h2, if_neg (by tauto)]
    have hc' := (axis_cost hZ0 hRc hZa h2).1
    rw [← h1] at hc'
    rw [Pt_abs p c hp1, if_pos h1] at hmain ⊢
    have := mul_le_mul_of_nonneg_left hc' (mul_nonneg hp' (abs_nonneg (coef w h ij.2)))
    have e : (1 - p) * |coef w h ij.2| * (1 / Real.sqrt r) = (1 - p) * |coef w h ij.2| *
        (1 / Real.sqrt (rN Z R ij.1 ij.2)) := rfl
    nlinarith
  · by_cases h2 : ij.2 = 0
    · rw [if_neg h1, if_pos h2, if_neg (by tauto)]
      have hc' := (axis_cost hZ0 hRc hZa h1).2
      rw [← h2] at hc'
      rw [Pt_abs p c hp1, if_neg h1] at hmain
      have hcw : |coef w h ij.2| = w := by
        have : coef w h ij.2 = w := by rw [h2]; simp [coef]
        rw [this, abs_of_nonneg hw0]
      rw [hcw] at hmain
      rw [Pt_abs p c hp1, if_neg h1, hcw]
      have := mul_le_mul_of_nonneg_left hc' (mul_nonneg (abs_nonneg (coef p c ij.1)) hw0)
      nlinarith
    · rw [if_neg h1, if_neg h2, if_pos (And.intro h1 h2)]
      have hal : 1 / Real.sqrt r ≤ cA a * ((ij.1 : ℝ) ^ 2 + (ij.2 : ℝ) ^ 2) ^ ((1 : ℝ) / 4) :=
        hoff.trans (clip_le_cA hZ0 hZa ij)
      rw [min_eq_left hal]
      rw [Pt_abs p c hp1, if_neg h1] at hmain ⊢
      nlinarith

/-! ## T1 -/

/-- T1 `test_sep` (heavy-seven §2, divisor-ranks §1 (1)), as `test_sep'`: the frozen statement plus `2 < f·M55`
(the frozen form is false for small `f`) and, until leg S3 is DONE, the block and central estimates `S3Est` -/
theorem test_sep' {m x E : ℕ} {ε A : ℤ} (hm : 9000000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hg : gN m x = 1 ∨ gN m x = 4 ∨ gN m x = 7) (hε : ε = 1 ∨ ε = -1) (hE : 8 ≤ E) (hEm : E ≤ m)
    (F : ℤ → ℝ) (X : ℤ) (β γ : ℝ) (hF : ∀ k : ℤ, F k = X * ((k : ℝ) * ((k : ℝ) - 1) / 2) + β * k + γ)
    (hX : Int.gcd X m = 7)
    {q Qp T : ℕ} (hq1 : 1 ≤ q) (hqQ : q ≤ Qp) (hQp : Qp ≤ 80) (k₀ : ℤ) (hT : 1 ≤ T)
    (t : ℤ → ℝ) (κ₀ κ₁ d₀ : ℝ) (ht : ∀ j : ℤ, t j = κ₀ + κ₁ * j) (htd : ∀ j : ℤ, |j| < T → |t j| ≤ d₀)
    (hcong : ∀ j : ℤ, |j| < T → ∃ J : ℤ, F (k₀ + q * j) - ε * (x : ℝ) ^ 2 / m - t j = (gN m x : ℝ) * J)
    (hwin : CrossWin m x E ε A F (k₀ - q * ((T : ℤ) - 1)) (k₀ + q * ((T : ℤ) - 1)))
    {w h p c f : ℝ} (hh : 0 < h) (hhw : h ≤ w) (hc : 0 < c) (hcp : c ≤ p) (hw1 : w + h < 1) (hp1 : p + c < 1)
    (harc : w + h ≤ ((E : ℝ) - 5) * gN m x / m) (hplat : d₀ + 2 * gN m x / M55 ≤ p - c)
    (hf : 0 < f) (hfT : f * m - 1 ≤ T)
    (hfM : 2 < f * M55) (hS3 : S3Est w h p c (7 * Qp ^ 2 / M55)) :
    ∃ u u1 v v1 C b0 b1 : ℝ, 0 ≤ u ∧ 0 ≤ u1 ∧ 0 ≤ v ∧ 0 ≤ v1 ∧ 0 ≤ C ∧ 0 ≤ b0 ∧ 0 ≤ b1 ∧
      u ≤ uU w h ∧ u1 ≤ u1U w h ∧ v ≤ uU p c ∧ v1 ≤ u1U p c ∧ C ≤ CU w h p c ∧ b0 ≤ b0U p c ∧ b1 ≤ b1U p c ∧
      w - p ≤ Err 7 Qp 7 w p c f u u1 v v1 C b0 b1 := by
  have hm0 : 0 < m := by omega
  have hmpos : (0 : ℝ) < m := by exact_mod_cast hm0
  have hM : (0 : ℝ) < M55 := by unfold M55; norm_num
  have hmR : M55 ≤ (m : ℝ) := by unfold M55; exact_mod_cast hm
  have hg0 : 0 < gN m x := Nat.gcd_pos_of_pos_left _ hm0
  have hw0 : 0 ≤ w := by linarith
  have hp0 : 0 ≤ p := by linarith
  set a : ℝ := 7 * (Qp : ℝ) ^ 2 / M55 with hadef
  -- Z
  set e : ℕ := Nat.gcd m (q ^ 2 * X.natAbs) with hedef
  set Z : ℕ := m / e with hZdef
  have hem : e ∣ m := Nat.gcd_dvd_left _ _
  have he0 : 0 < e := Nat.gcd_pos_of_pos_left _ hm0
  have hZe : Z * e = m := Nat.div_mul_cancel hem
  have hZ0 : 0 < Z := by
    rcases Nat.eq_zero_or_pos Z with h0 | h0
    · rw [h0, zero_mul] at hZe; omega
    · exact h0
  have hX' : Nat.gcd m X.natAbs = 7 := by
    rw [Nat.gcd_comm]; have := hX; rw [Int.gcd_comm, igcd, Nat.gcd_comm] at this; exact this
  have h7m : 7 ∣ m := hX' ▸ Nat.gcd_dvd_left m X.natAbs
  have h7X : 7 ∣ X.natAbs := hX' ▸ Nat.gcd_dvd_right m X.natAbs
  have h7e : 7 ∣ e := Nat.dvd_gcd h7m (dvd_mul_of_dvd_right h7X _)
  have hele : e ≤ 7 * q ^ 2 := by
    have h1 : e ∣ q ^ 2 * Nat.gcd m X.natAbs := by
      rw [← Nat.gcd_mul_left]
      exact Nat.dvd_gcd (dvd_trans (Nat.gcd_dvd_left _ _) (dvd_mul_left _ _)) (Nat.gcd_dvd_right _ _)
    rw [hX'] at h1
    have h3 := Nat.le_of_dvd (by positivity) h1
    linarith
  have he7 : 7 ≤ e := Nat.le_of_dvd he0 h7e
  have hZR : (Z : ℝ) * e = m := by exact_mod_cast hZe
  have heR : (0 : ℝ) < e := by exact_mod_cast he0
  have hZle : (Z : ℝ) ≤ m / 7 := by
    rw [le_div_iff₀ (by norm_num)]
    have : (7 : ℝ) ≤ e := by exact_mod_cast he7
    nlinarith [show (0 : ℝ) ≤ Z from Nat.cast_nonneg Z]
  have hZa : 1 / (Z : ℝ) ≤ a := by
    have hZp : (0 : ℝ) < Z := by exact_mod_cast hZ0
    have h1 : 1 / (Z : ℝ) = e / m := by rw [← hZR]; field_simp
    rw [h1, hadef, div_le_div_iff₀ hmpos hM]
    have heq : (e : ℝ) ≤ 7 * q ^ 2 := by exact_mod_cast hele
    have hqQ' : (q : ℝ) ≤ Qp := by exact_mod_cast hqQ
    have hq2 : (q : ℝ) ^ 2 ≤ (Qp : ℝ) ^ 2 := pow_le_pow_left₀ (by positivity) hqQ' 2
    nlinarith
  -- g = 7 ⇒ 7 ∤ Z
  have h7Z : gN m x = 7 → ¬ 7 ∣ Z := by
    intro hg7 h7Z
    have h49 : 49 ∣ m := by rw [← hZe]; exact mul_dvd_mul h7Z h7e
    have h7x2 : 7 ∣ x ^ 2 := hg7 ▸ Nat.gcd_dvd_right m (x ^ 2)
    have h7x : 7 ∣ x := (Nat.Prime.dvd_of_dvd_pow (by norm_num) h7x2)
    have h49x : 49 ∣ x ^ 2 := by obtain ⟨y, hy⟩ := h7x; exact ⟨y ^ 2, by rw [hy]; ring⟩
    have := Nat.dvd_gcd h49 h49x
    rw [show Nat.gcd m (x ^ 2) = gN m x from rfl, hg7] at this
    omega
  obtain ⟨R, hR, hRc⟩ := exists_R_unit hm0 hg ⟨e, hZe.symm⟩ h7Z
  obtain ⟨l₀, n₀, hl₀, hn₀, hoff⟩ := small_line hZ0 hRc
  have hplat' : d₀ + 2 / ((m : ℝ) + 1) ≤ p - c := by
    have hgR : (1 : ℝ) ≤ gN m x := by exact_mod_cast hg0
    have : 2 / ((m : ℝ) + 1) ≤ 2 * gN m x / M55 := by
      rw [div_le_div_iff₀ (by linarith) hM]; nlinarith
    linarith
  obtain ⟨G, I, hI, hGs, hGb⟩ := sep_core hm hx1 hxm F X β γ hF hq1 k₀ hT t κ₀ κ₁ d₀ ht htd hcong hwin
    hh hhw hc hcp hw1 hp1 harc hplat' R hR l₀ n₀ hl₀ hn₀
  -- the comparison functions
  set S7 : ℝ := Real.sqrt (M55 / 7) / (f * M55 - 1) with hS7
  have hS70 : 0 ≤ S7 := div_nonneg (Real.sqrt_nonneg _) (by linarith)
  set f2 : ℤ → ℝ := fun n => (1 - p) * (|coef w h n| * (cA a ^ 2 * Real.sqrt |(n : ℝ)|)) with hf2
  set f3 : ℤ → ℝ := fun l => w * (|coef p c l| * (cA a ^ 2 * Real.sqrt |(l : ℝ)|)) with hf3
  set K1 : ℤ × ℤ → ℝ := fun ij => |Pt p c ij.1| * |coef w h ij.2| * S7 with hK1
  set K2 : ℤ × ℤ → ℝ := fun ij => if ij.1 = 0 then f2 ij.2 else 0 with hK2
  set K3 : ℤ × ℤ → ℝ := fun ij => if ij.2 = 0 then f3 ij.1 else 0 with hK3
  set K4 : ℤ × ℤ → ℝ := fun ij => if ij.1 ≠ 0 ∧ ij.2 ≠ 0 then |coef w h ij.2| * |coef p c ij.1| *
      min (1 / Real.sqrt (rN Z R ij.1 ij.2)) (cA a * ((ij.1 : ℝ) ^ 2 + (ij.2 : ℝ) ^ 2) ^ ((1 : ℝ) / 4)) else 0
    with hK4
  obtain ⟨sK4, hK4le⟩ := hS3 Z R hZ0 hRc hZa
  have hcA0 : 0 ≤ cA a := Real.rpow_nonneg (by positivity) _
  have hf20 : ∀ n, 0 ≤ f2 n := fun n => by simp only [hf2]; have : 0 ≤ 1 - p := by linarith
                                           positivity
  have hf30 : ∀ l, 0 ≤ f3 l := fun l => by simp only [hf3]; positivity
  have sK1 : Summable K1 := (summable_prod_abs (Pt p c) (coef w h) (Pt_summable hc (by linarith))
    (coef_summable hh)).mul_right S7
  have sf2 : Summable f2 := by
    have := ((sqrt_coef_summable (w := w) hh).mul_left (cA a ^ 2)).mul_left (1 - p)
    refine this.congr (fun n => ?_)
    simp only [hf2]; ring
  have sf3 : Summable f3 := by
    have := ((sqrt_coef_summable (w := p) hc).mul_left (cA a ^ 2)).mul_left w
    refine this.congr (fun n => ?_)
    simp only [hf3]; ring
  have sK2 : Summable K2 := axis1_summable sf2
  have sK3 : Summable K3 := axis2_summable sf3
  -- pointwise
  have hsq7 : ∀ r : ℕ, r ≤ Z → Real.sqrt r / T ≤ S7 := by
    intro r hr
    have h1 : Real.sqrt r ≤ Real.sqrt (m / 7) := Real.sqrt_le_sqrt (le_trans (by exact_mod_cast hr) hZle)
    have hTp : (0 : ℝ) < T := by exact_mod_cast hT
    exact (div_le_div_of_nonneg_right h1 hTp.le).trans (sqrtT_mono hmR hfM hfT)
  have hpt : ∀ ij : ℤ × ℤ, ‖G ij‖ ≤ K1 ij + K2 ij + K3 ij + K4 ij := by
    intro ij
    refine (hGb ij).trans ?_
    have hK10 : 0 ≤ K1 ij := by simp only [hK1]; positivity
    have hK20 : 0 ≤ K2 ij := by simp only [hK2]; split_ifs <;> [exact hf20 _; exact le_refl 0]
    have hK30 : 0 ≤ K3 ij := by simp only [hK3]; split_ifs <;> [exact hf30 _; exact le_refl 0]
    have hK40 : 0 ≤ K4 ij := by
      simp only [hK4]; split_ifs
      · exact mul_nonneg (by positivity) (le_min (by positivity) (by positivity))
      · exact le_refl 0
    split_ifs with hl
    · linarith
    rw [red_eq_rN m hm0 q X R ij.1 ij.2]
    have hax : ij ≠ 0 := by rintro rfl; apply hl; simp
    exact mode_split hZ0 hRc hZa hw0 (by linarith) hT hsq7 ij (hoff ij hl) hax
  -- the sums
  have hre := re_le_of_hasSum hGs (((sK1.add sK2).add sK3).add sK4) hpt
  rw [Complex.ofReal_re] at hre
  rw [((sK1.add sK2).add sK3).tsum_add sK4, (sK1.add sK2).tsum_add sK3, sK1.tsum_add sK2] at hre
  -- Σ K1
  have hnP : Summable (fun n : ℤ => ‖|Pt p c n|‖) := by simpa using Pt_summable hc (by linarith : p ≤ 1)
  have hnW : Summable (fun n : ℤ => ‖|coef w h n|‖) := by simpa using coef_summable (w := w) hh
  have eK1 : ∑' ij, K1 ij = (∑' l, |Pt p c l|) * (∑' n, |coef w h n|) * S7 := by
    rw [tsum_prod_gen (fun n => |Pt p c n|) (fun n => |coef w h n|) hnP hnW, ← tsum_mul_right]
  have hPsum : ∑' l, |Pt p c l| ≤ 1 - p + uU p c := by
    rw [tsum_split0 _ (Pt_summable hc (by linarith))]
    rw [Pt_abs p c (by linarith), if_pos rfl]
    have e1 : ∑' l : ℤ, (if l = 0 then 0 else |Pt p c l|) = ∑' l : ℤ, (if l = 0 then 0 else |coef p c l|) := by
      apply tsum_congr; intro l; split_ifs with hl
      · rfl
      · rw [Pt_abs p c (by linarith), if_neg hl]
    rw [e1]
    have := u_le_uU (a := p) hc
    linarith
  have hWsum : ∑' n, |coef w h n| ≤ w + uU w h := by
    rw [tsum_split_y hh hw0]
    have := u_le_uU (a := w) hh
    linarith
  have hP0 : 0 ≤ ∑' l, |Pt p c l| := tsum_nonneg (fun _ => abs_nonneg _)
  have hW0 : 0 ≤ ∑' n, |coef w h n| := tsum_nonneg (fun _ => abs_nonneg _)
  have hK1b : ∑' ij, K1 ij ≤ (1 - p + uU p c) * (w + uU w h) * S7 := by
    rw [eK1]
    apply mul_le_mul_of_nonneg_right _ hS70
    exact mul_le_mul hPsum hWsum hW0 (by linarith [hP0])
  -- Σ K2, Σ K3
  have hsq_eq : ∀ (g : ℤ → ℝ), Summable (fun n : ℤ => Real.sqrt |(n : ℝ)| * |g n|) →
      ∑' n : ℤ, Real.sqrt |(n : ℝ)| * |g n| = ∑' n : ℤ, (if n = 0 then 0 else Real.sqrt |(n : ℝ)| * |g n|) := by
    intro g _
    apply tsum_congr; intro n; split_ifs with hn
    · rw [hn]; simp
    · rfl
  have hK2b : ∑' ij, K2 ij ≤ (1 - p) * (cA a ^ 2 * u1U w h) := by
    rw [axis1_tsum f2]
    have e : ∑' n, f2 n = (1 - p) * (cA a ^ 2 * ∑' n : ℤ, Real.sqrt |(n : ℝ)| * |coef w h n|) := by
      rw [← tsum_mul_left, ← tsum_mul_left]
      apply tsum_congr; intro n; simp only [hf2]; ring
    rw [e, hsq_eq (coef w h) (sqrt_coef_summable hh)]
    apply mul_le_mul_of_nonneg_left _ (by linarith)
    exact mul_le_mul_of_nonneg_left (u1_le_u1U hh) (by positivity)
  have hK3b : ∑' ij, K3 ij ≤ w * (cA a ^ 2 * u1U p c) := by
    rw [axis2_tsum f3]
    have e : ∑' n, f3 n = w * (cA a ^ 2 * ∑' n : ℤ, Real.sqrt |(n : ℝ)| * |coef p c n|) := by
      rw [← tsum_mul_left, ← tsum_mul_left]
      apply tsum_congr; intro n; simp only [hf3]; ring
    rw [e, hsq_eq (coef p c) (sqrt_coef_summable hc)]
    apply mul_le_mul_of_nonneg_left _ hw0
    exact mul_le_mul_of_nonneg_left (u1_le_u1U hc) (by positivity)
  refine ⟨uU w h, u1U w h, uU p c, u1U p c, CU w h p c, b0U p c, b1U p c, uU_nonneg w h hh, u1U_nonneg w h hh,
    uU_nonneg p c hc, u1U_nonneg p c hc, CU_nonneg w h p c hh hc hp0 (by linarith), b0U_nonneg p c hc,
    b1U_nonneg p c hc, le_rfl, le_rfl, le_rfl, le_rfl, le_rfl, le_rfl, le_rfl, ?_⟩
  have hfinal : w - p ≤ cA a ^ 2 * (u1U w h * (1 - p) + u1U p c * w) +
      Real.sqrt (M55 / 7) * ((w + uU w h) * (1 - p + uU p c)) / (f * M55 - 1) +
      (2 * cA a * (CU w h p c + 2 * (b0U p c * u1U w h + b1U p c * uU w h)) + cU a * uU w h * uU p c +
        (cV a - cU a) * uU w h * (b2 p c + 2 * b0U p c)) := by
    have e1 : (1 - p + uU p c) * (w + uU w h) * S7 =
        Real.sqrt (M55 / 7) * ((w + uU w h) * (1 - p + uU p c)) / (f * M55 - 1) := by
      rw [hS7]; ring
    linarith only [hK1b, hK2b, hK3b, hK4le, hre, hI, e1]
  clear_value a
  subst hadef
  simp only [Err, Nat.cast_ofNat]
  unfold cU at hfinal
  unfold cV cA at hfinal
  linarith only [hfinal]

end F12S.R8.S
