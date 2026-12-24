import R6Base
import WeylTop.Basic

/-!
# Round 6, leg 1: the trapezoid on ℝ/ℤ and its Fourier series (group T of `F12S/DESIGN-ROUND6.md` §2.2)

Statements T1–T6 as in the sketches `R6Defs.lean` (T1–T5) and `R6Ledger.lean` (T6), same names and types.
T1 is proved from Mathlib's Fourier series of the Bernoulli polynomial `B₂` (`hasSum_one_div_nat_pow_mul_fourier`):
the trapezoid is a combination of four translates of `B₂({·})` (a second difference of a periodic quadratic spline).
T5 is an elementary integral bound (periodicity, substitution, monotonicity).
-/

namespace F12S.R6

open Real Finset F12S

/-! ## Elementary facts on `trap` -/

/-- T4: range of the trapezoid -/
theorem trap_range (w h y : ℝ) : 0 ≤ trap w h y ∧ trap w h y ≤ 1 :=
  ⟨le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩

/-- T4: support of the trapezoid -/
theorem trap_support {w h y : ℝ} (hh : 0 < h) (hy : 0 < trap w h y) : |y - round y| < (w + h) / 2 := by
  unfold trap at hy
  have h1 : 0 < min 1 (((w + h) / 2 - |y - round y|) / h) := by
    rcases le_total 0 (min 1 (((w + h) / 2 - |y - round y|) / h)) with h0 | h0
    · rw [max_eq_right h0] at hy; exact hy
    · rw [max_eq_left h0] at hy; exact absurd hy (lt_irrefl 0)
  have h2 : 0 < ((w + h) / 2 - |y - round y|) / h := lt_of_lt_of_le h1 (min_le_right _ _)
  have h3 := (div_pos_iff_of_pos_right hh).mp h2
  linarith

lemma trap_eq_zero {w h y : ℝ} (hh : 0 < h) (hy : (w + h) / 2 ≤ |y - round y|) : trap w h y = 0 := by
  rcases (trap_range w h y).1.lt_or_eq with h0 | h0
  · exact absurd (trap_support hh h0) (not_lt.mpr hy)
  · exact h0.symm

lemma trap_add_int (w h y : ℝ) (m : ℤ) : trap w h (y + m) = trap w h y := by
  unfold trap
  rw [round_add_intCast]
  push_cast
  ring_nf

lemma trap_periodic (w h : ℝ) : Function.Periodic (trap w h) 1 := by
  intro y
  have := trap_add_int w h y 1
  simpa using this

lemma dist_continuous : Continuous (fun y : ℝ => |y - round y|) := by
  have e : (fun y : ℝ => |y - round y|) = fun y => ‖((y : ℝ) : AddCircle (1 : ℝ))‖ := by
    funext y; rw [AddCircle.norm_eq]; simp
  rw [e]
  exact continuous_norm.comp (AddCircle.continuous_mk' (1 : ℝ))

lemma trap_continuous (w h : ℝ) : Continuous (trap w h) := by
  unfold trap
  exact continuous_const.max (continuous_const.min ((continuous_const.sub dist_continuous).div_const h))

lemma dist_eq_abs {s : ℝ} (hs : |s| ≤ 1 / 2) : |s - round s| = |s| := by
  apply le_antisymm
  · simpa using round_le s 0
  · rcases eq_or_ne (round s) 0 with h0 | h0
    · simp [h0]
    · have h1 : (1 : ℝ) ≤ |(round s : ℝ)| := by
        rw [← Int.cast_abs]; exact_mod_cast Int.one_le_abs h0
      have h2 := abs_sub_abs_le_abs_sub (round s : ℝ) s
      rw [abs_sub_comm] at h2
      linarith

/-- the trapezoid on `[-1/2, 1/2]` in the three regions -/
lemma trap_mid (w h : ℝ) {s : ℝ} (hs : |s| ≤ 1 / 2) :
    trap w h s = max 0 (min 1 (((w + h) / 2 - |s|) / h)) := by
  unfold trap; rw [dist_eq_abs hs]

/-! ## T2, T3: the coefficients -/

/-- T2: the inverse-square envelope of the coefficients -/
theorem coef_abs_le {w h : ℝ} (hh : 0 < h) {n : ℤ} (hn : n ≠ 0) :
    |coef w h n| ≤ 1 / (π ^ 2 * h * (n : ℝ) ^ 2) := by
  have hn' : (n : ℝ) ≠ 0 := Int.cast_ne_zero.mpr hn
  have hn2 : 0 < (n : ℝ) ^ 2 := by positivity
  have hD : 0 < π ^ 2 * h * (n : ℝ) ^ 2 := by positivity
  rw [coef, if_neg hn, abs_div, abs_of_pos hD, abs_mul]
  gcongr
  exact mul_le_one₀ (abs_sin_le_one _) (abs_nonneg _) (abs_sin_le_one _)

/-- T3: absolute summability -/
theorem coef_summable {w h : ℝ} (hh : 0 < h) : Summable (fun n : ℤ => |coef w h n|) := by
  have hs : Summable (fun n : ℤ => (if n = 0 then |w| else 0) + 1 / (π ^ 2 * h) * (1 / (n : ℝ) ^ 2)) :=
    (hasSum_ite_eq (0 : ℤ) |w|).summable.add ((summable_one_div_int_pow.mpr one_lt_two).mul_left _)
  refine Summable.of_nonneg_of_le (fun _ => abs_nonneg _) (fun n => ?_) hs
  by_cases hn : n = 0
  · subst hn; simp [coef]
  · rw [if_neg hn, zero_add, one_div_mul_one_div]
    exact coef_abs_le hh hn

lemma coef_neg (w h : ℝ) (n : ℤ) : coef w h (-n) = coef w h n := by
  unfold coef
  by_cases hn : n = 0
  · simp [hn]
  · rw [if_neg (neg_ne_zero.mpr hn), if_neg hn]
    push_cast
    rw [mul_neg, mul_neg, Real.sin_neg, Real.sin_neg, neg_sq]
    ring

lemma coef_eq_cos {w h a b : ℝ} (hh : 0 < h) (ha : a = (w - h) / 2) (hb : b = (w + h) / 2) {n : ℤ}
    (hn : n ≠ 0) :
    coef w h n = (Real.cos (2 * π * ((n : ℝ) * a)) - Real.cos (2 * π * ((n : ℝ) * b))) /
      (2 * π ^ 2 * h * (n : ℝ) ^ 2) := by
  have hn' : (n : ℝ) ≠ 0 := Int.cast_ne_zero.mpr hn
  have hs : Real.sin (π * w * n) * Real.sin (π * h * n) =
      (Real.cos (2 * π * ((n : ℝ) * a)) - Real.cos (2 * π * ((n : ℝ) * b))) / 2 := by
    rw [show π * w * (n : ℝ) = π * (n * a) + π * (n * b) by rw [ha, hb]; ring,
      show π * h * (n : ℝ) = π * (n * b) - π * (n * a) by rw [ha, hb]; ring,
      show 2 * π * ((n : ℝ) * a) = 2 * (π * (n * a)) by ring,
      show 2 * π * ((n : ℝ) * b) = 2 * (π * (n * b)) by ring,
      Real.sin_add, Real.sin_sub, Real.cos_two_mul, Real.cos_two_mul]
    linear_combination (Real.sin (π * (n * b)) ^ 2 - 1) * Real.sin_sq_add_cos_sq (π * (n * a)) -
      (Real.sin (π * (n * a)) ^ 2 - 1) * Real.sin_sq_add_cos_sq (π * (n * b))
  rw [coef, if_neg hn, hs]
  have := pi_pos.ne'
  field_simp

/-! ## T1: the Fourier series -/

lemma cos_ee (t : ℝ) : ((Real.cos (2 * π * t) : ℝ) : ℂ) = (WeylTop.ee t + WeylTop.ee (-t)) / 2 := by
  simp only [Complex.ofReal_cos, Complex.cos, WeylTop.ee]
  push_cast
  ring_nf

lemma fourier_fract (m : ℤ) (z : ℝ) :
    fourier (T := 1) m ((Int.fract z : ℝ) : UnitAddCircle) = WeylTop.ee (m * z) := by
  rw [fourier_coe_apply]
  have e : (m : ℝ) * z = (m : ℝ) * Int.fract z + ((m * ⌊z⌋ : ℤ) : ℝ) := by
    rw [Int.fract]; push_cast; ring
  rw [e, WeylTop.ee_add, WeylTop.ee_intCast, mul_one]
  unfold WeylTop.ee
  congr 1
  push_cast
  ring

/-- the Fourier series of `B₂({z})`, from Mathlib -/
lemma bern_hasSum (z : ℝ) :
    HasSum (fun n : ℕ => 1 / (n : ℂ) ^ 2 * (WeylTop.ee (n * z) + WeylTop.ee (-(n * z))))
      ((2 * π ^ 2 * (Int.fract z ^ 2 - Int.fract z + 1 / 6) : ℝ) : ℂ) := by
  have hx : Int.fract z ∈ Set.Icc (0 : ℝ) 1 := ⟨Int.fract_nonneg z, (Int.fract_lt_one z).le⟩
  have H := hasSum_one_div_nat_pow_mul_fourier (k := 2) le_rfl hx
  have hB : bernoulliFun 2 (Int.fract z) = Int.fract z ^ 2 - Int.fract z + 1 / 6 := by
    simp [bernoulliFun, Polynomial.bernoulli_def, Finset.sum_range_succ, bernoulli_two]; ring
  rw [hB] at H
  convert H using 1
  · funext n
    rw [fourier_fract, fourier_fract]
    push_cast
    ring_nf
  · push_cast
    ring_nf
    rw [Complex.I_sq]
    simp [Nat.factorial]
    ring

lemma bern_val {s : ℝ} (hs1 : -1 < s) (hs2 : s < 1) (m : ℤ) :
    Int.fract (s + m) ^ 2 - Int.fract (s + m) + 1 / 6 = s ^ 2 - |s| + 1 / 6 := by
  rw [Int.fract_add_intCast]
  rcases le_or_gt 0 s with h0 | h0
  · rw [Int.fract_eq_self.mpr ⟨h0, hs2⟩, abs_of_nonneg h0]
  · have e : Int.fract s = s + 1 := by
      rw [Int.fract_eq_iff]
      exact ⟨by linarith, by linarith, -1, by push_cast; ring⟩
    rw [e, abs_of_neg h0]
    ring

lemma trap_formula0 {w h t : ℝ} (hh : 0 < h) (hw : h ≤ w) (ht0 : 0 ≤ t) :
    max 0 (min 1 (((w + h) / 2 - t) / h)) =
      w + (2 * ((w - h) / 2) ^ 2 - 2 * ((w + h) / 2) ^ 2 - |t + (w - h) / 2| - |t - (w - h) / 2| +
        |t + (w + h) / 2| + |t - (w + h) / 2|) / (2 * h) := by
  have hp : 0 ≤ (w - h) / 2 := by linarith
  rw [abs_of_nonneg (by linarith : 0 ≤ t + (w - h) / 2), abs_of_nonneg (by linarith : 0 ≤ t + (w + h) / 2)]
  rcases le_total t ((w - h) / 2) with h2 | h2
  · rw [abs_of_nonpos (by linarith : t - (w - h) / 2 ≤ 0), abs_of_nonpos (by linarith : t - (w + h) / 2 ≤ 0)]
    have e1 : 1 ≤ ((w + h) / 2 - t) / h := by rw [le_div_iff₀ hh]; linarith
    rw [min_eq_left e1, max_eq_right zero_le_one]
    field_simp
    ring
  · rcases le_total t ((w + h) / 2) with h3 | h3
    · rw [abs_of_nonneg (by linarith : 0 ≤ t - (w - h) / 2), abs_of_nonpos (by linarith : t - (w + h) / 2 ≤ 0)]
      have e1 : ((w + h) / 2 - t) / h ≤ 1 := by rw [div_le_one hh]; linarith
      have e2 : 0 ≤ ((w + h) / 2 - t) / h := div_nonneg (by linarith) hh.le
      rw [min_eq_right e1, max_eq_right e2]
      field_simp
      ring
    · rw [abs_of_nonneg (by linarith : 0 ≤ t - (w - h) / 2), abs_of_nonneg (by linarith : 0 ≤ t - (w + h) / 2)]
      have e1 : ((w + h) / 2 - t) / h ≤ 0 := div_nonpos_of_nonpos_of_nonneg (by linarith) hh.le
      rw [min_eq_right (e1.trans zero_le_one), max_eq_left e1]
      field_simp
      ring

lemma trap_formula {w h s : ℝ} (hh : 0 < h) (hw : h ≤ w) :
    max 0 (min 1 (((w + h) / 2 - |s|) / h)) =
      w + (2 * ((w - h) / 2) ^ 2 - 2 * ((w + h) / 2) ^ 2 - |s + (w - h) / 2| - |s - (w - h) / 2| +
        |s + (w + h) / 2| + |s - (w + h) / 2|) / (2 * h) := by
  rw [trap_formula0 hh hw (abs_nonneg s)]
  rcases le_total 0 s with h0 | h0
  · rw [abs_of_nonneg h0]
  · rw [abs_of_nonpos h0]
    rw [show -s + (w - h) / 2 = -(s - (w - h) / 2) by ring, abs_neg,
      show -s - (w - h) / 2 = -(s + (w - h) / 2) by ring, abs_neg,
      show -s + (w + h) / 2 = -(s - (w + h) / 2) by ring, abs_neg,
      show -s - (w + h) / 2 = -(s + (w + h) / 2) by ring, abs_neg]
    ring

lemma ee_mul_add (t x y : ℝ) : WeylTop.ee (t * (x + y)) = WeylTop.ee (t * x) * WeylTop.ee (t * y) := by
  rw [← WeylTop.ee_add]; congr 1; ring

lemma ee_neg_mul_add (t x y : ℝ) :
    WeylTop.ee (-(t * (x + y))) = WeylTop.ee (-(t * x)) * WeylTop.ee (-(t * y)) := by
  rw [← WeylTop.ee_add]; congr 1; ring

lemma ee_mul_sub (t x y : ℝ) : WeylTop.ee (t * (x - y)) = WeylTop.ee (t * x) * WeylTop.ee (-(t * y)) := by
  rw [← WeylTop.ee_add]; congr 1; ring

lemma ee_neg_mul_sub (t x y : ℝ) :
    WeylTop.ee (-(t * (x - y))) = WeylTop.ee (-(t * x)) * WeylTop.ee (t * y) := by
  rw [← WeylTop.ee_add]; congr 1; ring

/-- T1: the Fourier series converges absolutely to the trapezoid at every point -/
theorem trap_hasSum {w h : ℝ} (hh : 0 < h) (hw : h ≤ w) (h1 : w + h < 1) (y : ℝ) :
    HasSum (fun n : ℤ => ((coef w h n : ℝ) : ℂ) * WeylTop.ee ((n : ℝ) * y)) ((trap w h y : ℝ) : ℂ) := by
  obtain ⟨a, ha⟩ : ∃ a : ℝ, a = (w - h) / 2 := ⟨_, rfl⟩
  obtain ⟨b, hb⟩ : ∃ b : ℝ, b = (w + h) / 2 := ⟨_, rfl⟩
  set g : ℤ → ℂ := fun n => ((coef w h n : ℝ) : ℂ) * WeylTop.ee ((n : ℝ) * y) with hg
  have hgs : Summable g := by
    refine Summable.of_norm_bounded (coef_summable (w := w) hh) (fun n => ?_)
    simp only [hg, norm_mul, Complex.norm_real, Real.norm_eq_abs, WeylTop.norm_ee, mul_one, le_refl]
  have H1 := hgs.hasSum.nat_add_neg
  have H2a := (((bern_hasSum (y + a)).add (bern_hasSum (y - a))).sub (bern_hasSum (y + b))).sub
      (bern_hasSum (y - b))
  have H2b := H2a.mul_left ((1 / (4 * π ^ 2 * h) : ℝ) : ℂ)
  have H2 := (hasSum_ite_eq (0 : ℕ) ((2 * w : ℝ) : ℂ)).add H2b
  have hπ : (π : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr pi_ne_zero
  have hhC : (h : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hh.ne'
  have hX := H1.unique (by
    convert H2 using 1
    funext n
    by_cases hn : n = 0
    · subst hn
      simp [hg, coef, WeylTop.ee]
      ring
    · rw [if_neg hn, zero_add]
      simp only [hg]
      have hnZ : ((n : ℤ)) ≠ 0 := by exact_mod_cast hn
      have hnC : (n : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hn
      rw [coef_neg, coef_eq_cos hh ha hb hnZ, Complex.ofReal_div, Complex.ofReal_sub, cos_ee, cos_ee]
      push_cast
      simp only [neg_mul, ee_mul_add, ee_neg_mul_add, ee_mul_sub, ee_neg_mul_sub]
      field_simp
      ring)
  have hg0 : g 0 = (w : ℂ) := by simp [hg, coef, WeylTop.ee]
  -- the real identity
  have hy' : |y - round y| ≤ 1 / 2 := abs_sub_round y
  have hy2 := abs_le.mp hy'
  have hreal : trap w h y = 2 * w + 1 / (4 * π ^ 2 * h) *
      (2 * π ^ 2 * (Int.fract (y + a) ^ 2 - Int.fract (y + a) + 1 / 6) +
        2 * π ^ 2 * (Int.fract (y - a) ^ 2 - Int.fract (y - a) + 1 / 6) -
        2 * π ^ 2 * (Int.fract (y + b) ^ 2 - Int.fract (y + b) + 1 / 6) -
        2 * π ^ 2 * (Int.fract (y - b) ^ 2 - Int.fract (y - b) + 1 / 6)) - w := by
    have z1 : y + a = (y - round y + a) + ((round y : ℤ) : ℝ) := by ring
    have z2 : y - a = (y - round y - a) + ((round y : ℤ) : ℝ) := by ring
    have z3 : y + b = (y - round y + b) + ((round y : ℤ) : ℝ) := by ring
    have z4 : y - b = (y - round y - b) + ((round y : ℤ) : ℝ) := by ring
    have ha0 : 0 ≤ a := by rw [ha]; linarith
    have hb1 : b < 1 / 2 := by rw [hb]; linarith
    have hab : a ≤ b := by rw [ha, hb]; linarith
    rw [z1, z2, z3, z4, bern_val (by linarith) (by linarith), bern_val (by linarith) (by linarith),
      bern_val (by linarith) (by linarith), bern_val (by linarith) (by linarith)]
    unfold trap
    rw [trap_formula hh hw, ← ha, ← hb]
    have := pi_pos.ne'
    field_simp
    ring
  have hfin : ∑' n, g n = ((trap w h y : ℝ) : ℂ) := by
    rw [hreal]
    push_cast at hX ⊢
    linear_combination hX - hg0
  rw [← hfin]
  exact hgs.hasSum

/-! ## T6: tails -/

lemma tele_sum {F G : ℕ → ℝ} (N : ℕ) (hF0 : ∀ k, N < k → 0 ≤ F k) (hFG : ∀ k, N < k → F k + G k ≤ G (k - 1))
    (hG : ∀ k, 0 ≤ G k) (s : Finset ℕ) : ∑ k ∈ s, (if N < k then F k else 0) ≤ G N := by
  have hind : ∀ K : ℕ, ∑ k ∈ range (K + 1), (if N < k then F k else 0) + G (max N K) ≤ G N := by
    intro K
    induction K with
    | zero => simp
    | succ K ih =>
      rw [sum_range_succ]
      by_cases hK : N < K + 1
      · rw [if_pos hK, max_eq_right hK.le]
        rw [max_eq_right (Nat.lt_succ_iff.mp hK)] at ih
        have := hFG (K + 1) hK
        simp only [Nat.add_sub_cancel] at this
        linarith
      · rw [if_neg hK, max_eq_left (by omega), add_zero]
        rw [max_eq_left (by omega)] at ih
        exact ih
  set K := s.sup id
  have hsub : s ⊆ range (K + 1) := by
    intro k hk
    exact mem_range.mpr (Nat.lt_succ_of_le (le_sup (f := id) hk))
  calc ∑ k ∈ s, (if N < k then F k else 0)
      ≤ ∑ k ∈ range (K + 1), (if N < k then F k else 0) := by
        apply sum_le_sum_of_subset_of_nonneg hsub
        intro k _ _
        split_ifs with h
        · exact hF0 k h
        · exact le_refl 0
    _ ≤ G N := by linarith [hind K, hG (max N K)]

lemma int_tail {φ : ℕ → ℝ} (hφ : ∀ k, 0 ≤ φ k) {C : ℝ} (hC0 : 0 ≤ C) (hC : ∀ T : Finset ℕ, ∑ k ∈ T, φ k ≤ C)
    (f : ℤ → ℝ) (hf : ∀ n, f n ≤ φ n.natAbs) : ∑' n, f n ≤ 2 * C := by
  refine tsum_le_of_sum_le' (by linarith) (fun s => ?_)
  calc ∑ n ∈ s, f n ≤ ∑ n ∈ s, φ n.natAbs := sum_le_sum (fun n _ => hf n)
    _ = ∑ k ∈ s.image Int.natAbs, (s.filter (fun n => n.natAbs = k)).card • φ k := sum_comp φ Int.natAbs
    _ ≤ ∑ k ∈ s.image Int.natAbs, 2 * φ k := by
        apply sum_le_sum
        intro k _
        rw [nsmul_eq_mul]
        apply mul_le_mul_of_nonneg_right _ (hφ k)
        have hsub : s.filter (fun n => n.natAbs = k) ⊆ {(k : ℤ), -(k : ℤ)} := by
          intro n hn
          rw [mem_filter] at hn
          rcases Int.natAbs_eq n with e | e
          · rw [e, hn.2]; simp
          · rw [e, hn.2]; simp
        have := (card_le_card hsub).trans (card_insert_le _ _)
        simp only [card_singleton] at this
        exact_mod_cast this
    _ = 2 * ∑ k ∈ s.image Int.natAbs, φ k := by rw [mul_sum]
    _ ≤ 2 * C := by linarith [hC (s.image Int.natAbs)]

lemma natAbs_sq_real (n : ℤ) : ((n.natAbs : ℕ) : ℝ) ^ 2 = (n : ℝ) ^ 2 := by
  rw [Nat.cast_natAbs, Int.cast_abs, sq_abs]

lemma natAbs_real (n : ℤ) : ((n.natAbs : ℕ) : ℝ) = |(n : ℝ)| := by
  rw [Nat.cast_natAbs, Int.cast_abs]

/-- T6: `Σ_{|n| > N} |Û(n)| ≤ 2/(π²hN)` and `Σ_{|n| > N} √|n|·|Û(n)| ≤ 4/(π²h√N)` -/
theorem coef_tails {w h : ℝ} (hh : 0 < h) (N : ℕ) (hN : 1 ≤ N) :
    (∑' n : ℤ, if (N : ℤ) < |n| then |coef w h n| else 0) ≤ 2 / (π ^ 2 * h * N) ∧
    (∑' n : ℤ, if (N : ℤ) < |n| then Real.sqrt |(n : ℝ)| * |coef w h n| else 0) ≤
      4 / (π ^ 2 * h * Real.sqrt N) := by
  have hK : 0 < 1 / (π ^ 2 * h) := by positivity
  set K := 1 / (π ^ 2 * h) with hKdef
  have hNr : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have hcond : ∀ n : ℤ, ((N : ℤ) < |n| ↔ N < n.natAbs) := by
    intro n; rw [← Int.natCast_natAbs]; exact Int.ofNat_lt
  have hcoef : ∀ n : ℤ, N < n.natAbs → |coef w h n| ≤ K * (1 / ((n.natAbs : ℕ) : ℝ) ^ 2) := by
    intro n hn
    have hn0 : n ≠ 0 := by intro e; subst e; simp at hn
    rw [natAbs_sq_real, hKdef, one_div_mul_one_div]
    exact coef_abs_le hh hn0
  constructor
  · -- first tail
    have hb := int_tail (φ := fun k => if N < k then K * (1 / (k : ℝ) ^ 2) else 0)
      (fun k => by split_ifs <;> positivity) (C := K * (1 / N)) (by positivity)
      (fun T => tele_sum (F := fun k => K * (1 / (k : ℝ) ^ 2)) (G := fun k => K * (1 / (k : ℝ))) N
        (fun k _ => by positivity)
        (fun k hk => by
          have hk1 : 1 ≤ k - 1 := by omega
          have hc : ((k - 1 : ℕ) : ℝ) = (k : ℝ) - 1 := by
            rw [Nat.cast_sub (by omega)]; simp
          rw [hc]
          have hk2 : (2 : ℝ) ≤ k := by exact_mod_cast (by omega : 2 ≤ k)
          rw [← mul_add]
          apply mul_le_mul_of_nonneg_left _ hK.le
          rw [div_add_div _ _ (by positivity) (by positivity), div_le_div_iff₀ (by positivity) (by linarith)]
          nlinarith)
        (fun k => by positivity) T)
      (fun n => if N < |n| then |coef w h n| else 0) (fun n => by
        by_cases hn : (N : ℤ) < |n|
        · rw [if_pos hn, if_pos ((hcond n).mp hn)]; exact hcoef n ((hcond n).mp hn)
        · rw [if_neg hn]; split_ifs <;> positivity)
    calc _ ≤ 2 * (K * (1 / N)) := hb
      _ = 2 / (π ^ 2 * h * N) := by rw [hKdef]; field_simp
  · -- second tail
    have hb := int_tail (φ := fun k => if N < k then K * (Real.sqrt k * (1 / (k : ℝ) ^ 2)) else 0)
      (fun k => by split_ifs <;> positivity) (C := K * (2 / Real.sqrt N)) (by positivity)
      (fun T => tele_sum (F := fun k => K * (Real.sqrt k * (1 / (k : ℝ) ^ 2)))
        (G := fun k => K * (2 / Real.sqrt k)) N
        (fun k _ => by positivity)
        (fun k hk => by
          have hc : ((k - 1 : ℕ) : ℝ) = (k : ℝ) - 1 := by
            rw [Nat.cast_sub (by omega)]; simp
          rw [hc]
          have hk2 : (2 : ℝ) ≤ k := by exact_mod_cast (by omega : 2 ≤ k)
          rw [← mul_add]
          apply mul_le_mul_of_nonneg_left _ hK.le
          set s := Real.sqrt k with hs
          set r := Real.sqrt ((k : ℝ) - 1) with hr
          have hs2 : s ^ 2 = k := Real.sq_sqrt (by linarith)
          have hr2 : r ^ 2 = k - 1 := Real.sq_sqrt (by linarith)
          have hs0 : 0 < s := Real.sqrt_pos.mpr (by linarith)
          have hr0 : 0 < r := Real.sqrt_pos.mpr (by linarith)
          have key : r * (1 + 2 * s ^ 2) ≤ 2 * s ^ 3 := by
            have e1 : (r * (1 + 2 * s ^ 2)) ^ 2 = ((k : ℝ) - 1) * (1 + 2 * k) ^ 2 := by
              rw [mul_pow, hr2, hs2]
            have e2 : (2 * s ^ 3) ^ 2 = 4 * (k : ℝ) ^ 3 := by
              rw [show (2 * s ^ 3) ^ 2 = 4 * (s ^ 2) ^ 3 by ring, hs2]
            have hsq : (r * (1 + 2 * s ^ 2)) ^ 2 ≤ (2 * s ^ 3) ^ 2 := by
              rw [e1, e2]; nlinarith
            have hX : 0 ≤ r * (1 + 2 * s ^ 2) := by positivity
            have hY : 0 < 2 * s ^ 3 := by positivity
            nlinarith [mul_pos hY hY]
          rw [← hs2]
          rw [show s * (1 / (s ^ 2) ^ 2) + 2 / s = (1 + 2 * s ^ 2) / s ^ 3 by field_simp,
            div_le_div_iff₀ (by positivity) hr0]
          nlinarith)
        (fun k => by positivity) T)
      (fun n => if N < |n| then Real.sqrt |(n : ℝ)| * |coef w h n| else 0) (fun n => by
        by_cases hn : (N : ℤ) < |n|
        · rw [if_pos hn, if_pos ((hcond n).mp hn), ← natAbs_real]
          rw [mul_left_comm K]
          exact mul_le_mul_of_nonneg_left (hcoef n ((hcond n).mp hn)) (Real.sqrt_nonneg _)
        · rw [if_neg hn]; split_ifs <;> positivity)
    calc _ ≤ 2 * (K * (2 / Real.sqrt N)) := hb
      _ = 4 / (π ^ 2 * h * Real.sqrt N) := by
        have : 0 < Real.sqrt N := Real.sqrt_pos.mpr (by linarith)
        rw [hKdef]; field_simp; ring

/-! ## T5: the projection integral -/

lemma lin_int (c d p q : ℝ) : ∫ x in p..q, (c + d * x) = c * (q - p) + d * ((q ^ 2 - p ^ 2) / 2) := by
  rw [intervalIntegral.integral_add (by exact intervalIntegrable_const)
      (by exact (continuous_const.mul continuous_id).intervalIntegrable _ _),
    intervalIntegral.integral_const, intervalIntegral.integral_const_mul, integral_id, smul_eq_mul]
  ring

/-- the mean of the trapezoid over a period is `w` -/
lemma trap_period_integral {w h : ℝ} (hh : 0 < h) (hw : h ≤ w) (h1 : w + h < 1) (t : ℝ) :
    ∫ x in t..t + 1, trap w h x = w := by
  rw [(trap_periodic w h).intervalIntegral_add_eq t (-1 / 2), show (-1 / 2 : ℝ) + 1 = 1 / 2 by norm_num]
  have hi : ∀ p q : ℝ, IntervalIntegrable (trap w h) MeasureTheory.volume p q :=
    fun p q => (trap_continuous w h).intervalIntegrable p q
  set a := (w - h) / 2 with ha
  set b := (w + h) / 2 with hb
  have ha0 : 0 ≤ a := by rw [ha]; linarith
  have hab : a ≤ b := by rw [ha, hb]; linarith
  have hb1 : b < 1 / 2 := by rw [hb]; linarith
  rw [← intervalIntegral.integral_add_adjacent_intervals (hi (-1 / 2) (-b)) (hi (-b) (1 / 2)),
    ← intervalIntegral.integral_add_adjacent_intervals (hi (-b) (-a)) (hi (-a) (1 / 2)),
    ← intervalIntegral.integral_add_adjacent_intervals (hi (-a) a) (hi a (1 / 2)),
    ← intervalIntegral.integral_add_adjacent_intervals (hi a b) (hi b (1 / 2))]
  have hmid : ∀ x : ℝ, -1 / 2 ≤ x → x ≤ 1 / 2 → trap w h x = max 0 (min 1 ((b - |x|) / h)) := by
    intro x hx1 hx2
    rw [trap_mid w h (abs_le.mpr ⟨by linarith, hx2⟩), hb]
  have i1 : ∫ x in (-1 / 2)..(-b), trap w h x = ∫ x in (-1 / 2)..(-b), (0 + 0 * x) := by
    apply intervalIntegral.integral_congr
    intro x hx
    rw [Set.uIcc_of_le (by linarith)] at hx
    rw [hmid x hx.1 (by linarith [hx.2]), abs_of_neg (by linarith [hx.2])]
    have e1 : (b - -x) / h ≤ 0 := div_nonpos_of_nonpos_of_nonneg (by linarith [hx.2]) hh.le
    rw [min_eq_right (e1.trans zero_le_one), max_eq_left e1]; ring
  have i2 : ∫ x in (-b)..(-a), trap w h x = ∫ x in (-b)..(-a), (b / h + (1 / h) * x) := by
    apply intervalIntegral.integral_congr
    intro x hx
    rw [Set.uIcc_of_le (by linarith)] at hx
    rw [hmid x (by linarith [hx.1]) (by linarith [hx.2]), abs_of_nonpos (by linarith [hx.2])]
    have e1 : (b - -x) / h ≤ 1 := by rw [div_le_one hh]; linarith [hx.2]
    have e2 : 0 ≤ (b - -x) / h := div_nonneg (by linarith [hx.1]) hh.le
    rw [min_eq_right e1, max_eq_right e2]; field_simp; ring
  have i3 : ∫ x in (-a)..a, trap w h x = ∫ x in (-a)..a, (1 + 0 * x) := by
    apply intervalIntegral.integral_congr
    intro x hx
    rw [Set.uIcc_of_le (by linarith)] at hx
    have hxa : |x| ≤ a := abs_le.mpr ⟨hx.1, hx.2⟩
    rw [hmid x (by linarith [hx.1]) (by linarith [hx.2])]
    have e1 : 1 ≤ (b - |x|) / h := by rw [le_div_iff₀ hh]; linarith
    rw [min_eq_left e1, max_eq_right zero_le_one]; ring
  have i4 : ∫ x in a..b, trap w h x = ∫ x in a..b, (b / h + (-1 / h) * x) := by
    apply intervalIntegral.integral_congr
    intro x hx
    rw [Set.uIcc_of_le hab] at hx
    rw [hmid x (by linarith [hx.1]) (by linarith [hx.2]), abs_of_nonneg (by linarith [hx.1])]
    have e1 : (b - x) / h ≤ 1 := by rw [div_le_one hh]; linarith [hx.1]
    have e2 : 0 ≤ (b - x) / h := div_nonneg (by linarith [hx.2]) hh.le
    rw [min_eq_right e1, max_eq_right e2]; field_simp; ring
  have i5 : ∫ x in b..(1 / 2), trap w h x = ∫ x in b..(1 / 2), (0 + 0 * x) := by
    apply intervalIntegral.integral_congr
    intro x hx
    rw [Set.uIcc_of_le hb1.le] at hx
    rw [hmid x (by linarith [hx.1]) hx.2, abs_of_nonneg (by linarith [hx.1])]
    have e1 : (b - x) / h ≤ 0 := div_nonpos_of_nonpos_of_nonneg (by linarith [hx.1]) hh.le
    rw [min_eq_right (e1.trans zero_le_one), max_eq_left e1]; ring
  rw [i1, i2, i3, i4, i5, lin_int, lin_int, lin_int, lin_int, lin_int, ha, hb]
  field_simp
  ring

/-- T5 (PG §4, projection; SL (9), XII15 Lemma E): the instantaneous line sum equals the integral of the
product along the line, and is at least `w − (1−p)·⌈N(w+h)⌉/N` (shown here as the integral bound only) -/
theorem line_integral_lower {w h p c : ℝ} (hh : 0 < h) (hw : h ≤ w) (h1 : w + h < 1) (hc : 0 < c) (hp : c ≤ p)
    (h2 : p + c < 1) (n : ℤ) (hn : n ≠ 0) (V y : ℝ) :
    (w : ℝ) - (1 - p) * (Nat.ceil ((n.natAbs : ℝ) * (w + h)) : ℝ) / n.natAbs ≤
      ∫ v in (0 : ℝ)..1, trap w h (V - v) * trap p c (y + n * v - 1 / 2) := by
  set N : ℕ := n.natAbs with hNdef
  have hN : (0 : ℝ) < N := by rw [hNdef]; exact_mod_cast Int.natAbs_pos.mpr hn
  set k : ℕ := Nat.ceil ((N : ℝ) * (w + h)) with hkdef
  have hk : (N : ℝ) * (w + h) ≤ k := Nat.le_ceil _
  set U : ℝ → ℝ := fun v => trap w h (V - v) with hU
  set P : ℝ → ℝ := fun v => trap p c (y + n * v - 1 / 2) with hP
  have hUc : Continuous U := (trap_continuous w h).comp (continuous_const.sub continuous_id)
  have hPc : Continuous P :=
    (trap_continuous p c).comp (((continuous_const.add (continuous_const.mul continuous_id)).sub
      continuous_const))
  have hii : ∀ {f : ℝ → ℝ}, Continuous f → ∀ p q : ℝ, IntervalIntegrable f MeasureTheory.volume p q :=
    fun hf p q => hf.intervalIntegrable p q
  have hU01 : ∀ v, 0 ≤ U v ∧ U v ≤ 1 := fun v => trap_range _ _ _
  have hP01 : ∀ v, 0 ≤ P v ∧ P v ≤ 1 := fun v => trap_range _ _ _
  -- (i) the mean of U
  have hU1 : ∫ v in (0 : ℝ)..1, U v = w := by
    simp only [hU]
    rw [intervalIntegral.integral_comp_sub_left (fun x => trap w h x) V,
      show V - 0 = (V - 1) + 1 by ring]
    exact trap_period_integral hh hw h1 _
  -- (ii) the split
  have hsplit : ∫ v in (0 : ℝ)..1, U v * P v =
      (∫ v in (0 : ℝ)..1, U v) - ∫ v in (0 : ℝ)..1, U v * (1 - P v) := by
    have := intervalIntegral.integral_sub (μ := MeasureTheory.volume) (a := 0) (b := 1)
      (f := fun v => U v) (g := fun v => U v * (1 - P v)) (hii hUc 0 1)
      (hii (hUc.mul (continuous_const.sub hPc)) 0 1)
    rw [← this]
    congr 1; funext v; ring
  -- (iii) periodicity of U(1-P)
  have hper : Function.Periodic (fun v => U v * (1 - P v)) 1 := by
    intro v
    simp only [hU, hP]
    rw [show V - (v + 1) = (V - v) + ((-1 : ℤ) : ℝ) by push_cast; ring, trap_add_int,
      show y + n * (v + 1) - 1 / 2 = (y + n * v - 1 / 2) + ((n : ℤ) : ℝ) by ring, trap_add_int]
  have hb1 : (w + h) / 2 < 1 / 2 := by linarith
  set b := (w + h) / 2 with hb
  have hb0 : 0 < b := by rw [hb]; linarith
  have hW : ∫ v in (0 : ℝ)..1, U v * (1 - P v) = ∫ v in (V - 1 / 2)..(V - 1 / 2) + 1, U v * (1 - P v) := by
    have := hper.intervalIntegral_add_eq 0 (V - 1 / 2)
    rw [zero_add] at this
    exact this
  have hUP : Continuous (fun v => U v * (1 - P v)) := hUc.mul (continuous_const.sub hPc)
  have hPP : Continuous (fun v => 1 - P v) := continuous_const.sub hPc
  -- U vanishes off [V - b, V + b] within [V - 1/2, V + 1/2]
  have hUzero : ∀ v, b ≤ |V - v| → |V - v| ≤ 1 / 2 → U v = 0 := by
    intro v hv1 hv2
    simp only [hU]
    apply trap_eq_zero hh
    rw [dist_eq_abs hv2]; exact hv1
  -- (iv) restrict to the support
  have hiv : ∫ v in (V - 1 / 2)..(V - 1 / 2) + 1, U v * (1 - P v) ≤ ∫ v in (V - b)..(V + b), (1 - P v) := by
    rw [show V - 1 / 2 + 1 = V + 1 / 2 by ring,
      ← intervalIntegral.integral_add_adjacent_intervals (hii hUP (V - 1 / 2) (V - b)) (hii hUP (V - b) (V + 1 / 2)),
      ← intervalIntegral.integral_add_adjacent_intervals (hii hUP (V - b) (V + b)) (hii hUP (V + b) (V + 1 / 2))]
    have z1 : ∫ v in (V - 1 / 2)..(V - b), U v * (1 - P v) = 0 := by
      rw [← intervalIntegral.integral_zero (a := V - 1 / 2) (b := V - b) (μ := MeasureTheory.volume)]
      apply intervalIntegral.integral_congr
      intro v hv
      rw [Set.uIcc_of_le (by linarith)] at hv
      show U v * (1 - P v) = 0
      rw [hUzero v (by rw [abs_of_nonneg (by linarith [hv.2])]; linarith [hv.2])
        (by rw [abs_of_nonneg (by linarith [hv.2])]; linarith [hv.1]), zero_mul]
    have z2 : ∫ v in (V + b)..(V + 1 / 2), U v * (1 - P v) = 0 := by
      rw [← intervalIntegral.integral_zero (a := V + b) (b := V + 1 / 2) (μ := MeasureTheory.volume)]
      apply intervalIntegral.integral_congr
      intro v hv
      rw [Set.uIcc_of_le (by linarith)] at hv
      show U v * (1 - P v) = 0
      rw [hUzero v (by rw [abs_of_nonpos (by linarith [hv.1])]; linarith [hv.1])
        (by rw [abs_of_nonpos (by linarith [hv.1])]; linarith [hv.2]), zero_mul]
    rw [z1, z2, zero_add, add_zero]
    apply intervalIntegral.integral_mono_on (by linarith) (hii hUP _ _) (hii hPP _ _)
    intro v _
    exact mul_le_of_le_one_left (by linarith [(hP01 v).2]) (hU01 v).2
  -- (v) extend to k/N
  have hkN : V + b ≤ V - b + k / N := by
    have : 2 * b ≤ k / N := by rw [le_div_iff₀ hN, hb]; linarith
    linarith
  have hv : ∫ v in (V - b)..(V + b), (1 - P v) ≤ ∫ v in (V - b)..(V - b + k / N), (1 - P v) := by
    rw [← intervalIntegral.integral_add_adjacent_intervals (hii hPP (V - b) (V + b)) (hii hPP (V + b) (V - b + k / N))]
    have : 0 ≤ ∫ v in (V + b)..(V - b + k / N), (1 - P v) :=
      intervalIntegral.integral_nonneg hkN (fun v _ => by linarith [(hP01 v).2])
    linarith
  -- (vi) the integral of P over k/N
  have hPint : ∫ v in (V - b)..(V - b + k / N), P v = k * p / N := by
    simp only [hP]
    have e : ∀ v : ℝ, y + n * v - 1 / 2 = (n : ℝ) * v + (y - 1 / 2) := fun v => by ring
    simp only [e]
    have hnR : (n : ℝ) ≠ 0 := Int.cast_ne_zero.mpr hn
    rw [intervalIntegral.integral_comp_mul_add (fun x => trap p c x) hnR]
    have hiP : ∀ t₁ t₂ : ℝ, IntervalIntegrable (trap p c) MeasureTheory.volume t₁ t₂ :=
      fun t₁ t₂ => (trap_continuous p c).intervalIntegrable t₁ t₂
    have hNabs : (N : ℝ) = |(n : ℝ)| := by rw [hNdef, natAbs_real]
    rcases lt_or_gt_of_ne hnR with hneg | hpos
    · rw [abs_of_neg hneg] at hNabs
      have e2 : (n : ℝ) * (V - b + k / N) + (y - 1 / 2) =
          ((n : ℝ) * (V - b) + (y - 1 / 2)) + ((-(k : ℤ)) • (1 : ℝ)) := by
        rw [hNabs, zsmul_eq_mul]; push_cast; field_simp; ring
      rw [e2, (trap_periodic p c).intervalIntegral_add_zsmul_eq _ _ hiP, trap_period_integral hc hp h2,
        smul_eq_mul, zsmul_eq_mul, hNabs]
      push_cast
      field_simp
    · rw [abs_of_pos hpos] at hNabs
      have e2 : (n : ℝ) * (V - b + k / N) + (y - 1 / 2) =
          ((n : ℝ) * (V - b) + (y - 1 / 2)) + (((k : ℤ)) • (1 : ℝ)) := by
        rw [hNabs, zsmul_eq_mul]; push_cast; field_simp; ring
      rw [e2, (trap_periodic p c).intervalIntegral_add_zsmul_eq _ _ hiP, trap_period_integral hc hp h2,
        smul_eq_mul, zsmul_eq_mul, hNabs]
      push_cast
      field_simp
  have hvi : ∫ v in (V - b)..(V - b + k / N), (1 - P v) = k / N - k * p / N := by
    rw [intervalIntegral.integral_sub (continuous_const.intervalIntegrable _ _) (hii hPc _ _),
      intervalIntegral.integral_const, smul_eq_mul, hPint]
    ring
  -- conclusion
  show w - (1 - p) * (k : ℝ) / N ≤ ∫ v in (0 : ℝ)..1, U v * P v
  rw [hsplit, hU1, hW]
  have : (1 - p) * (k : ℝ) / N = k / N - k * p / N := by ring
  linarith [hiv, hv, hvi]

end F12S.R6
