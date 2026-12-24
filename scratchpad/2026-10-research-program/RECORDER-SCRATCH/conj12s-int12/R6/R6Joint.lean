import R6Costs

/-!
# Round 6, leg 7: the joint prime-power bill on the box (`R6Joint`)

Statements E1 `chord`, E2 `clipped_dir`, E3 `joint`, E4 `box_le` of the sketch `F12S/sketch/round6/R6Layer.lean`
(namespace `F12S.R6`; definitions from `R6LayerDefs`). E3 and E4 are proved as `joint'`, `box_le'` with the added
hypothesis `0 ≤ θ` (`NOTES-B.md`: both are false for θ < 0 at I = 0). Texts: NB §§2–3, PG §2.
-/

set_option linter.unusedVariables false
set_option linter.unusedTactic false

namespace F12S.R6

open Real Finset F12S

/-! ## E1 -/

theorem conv_term {b s U l : ℝ} (hb : 0 ≤ b) (hl0 : 0 ≤ l) (hl1 : l ≤ 1) :
    max 0 (b * (2 : ℝ) ^ (l * U / 2) - s) ≤
      (1 - l) * max 0 (b * (2 : ℝ) ^ ((0 : ℝ) / 2) - s) + l * max 0 (b * (2 : ℝ) ^ (U / 2) - s) := by
  have hexp : (2 : ℝ) ^ (l * U / 2) ≤ (1 - l) + l * (2 : ℝ) ^ (U / 2) := by
    have h := Real.geom_mean_le_arith_mean2_weighted (w₁ := 1 - l) (w₂ := l) (p₁ := 1)
      (p₂ := (2 : ℝ) ^ (U / 2)) (by linarith) hl0 zero_le_one (by positivity) (by ring)
    rw [Real.one_rpow, one_mul, ← Real.rpow_mul (by norm_num)] at h
    rw [show l * U / 2 = U / 2 * l by ring]; linarith
  rw [zero_div, Real.rpow_zero, mul_one]
  have h1 : b * (2 : ℝ) ^ (l * U / 2) - s ≤ (1 - l) * (b - s) + l * (b * (2 : ℝ) ^ (U / 2) - s) := by
    nlinarith [mul_le_mul_of_nonneg_left hexp hb]
  have hl1' : 0 ≤ 1 - l := by linarith
  have m1 := mul_le_mul_of_nonneg_left (le_max_right 0 (b - s)) hl1'
  have m2 := mul_le_mul_of_nonneg_left (le_max_right 0 (b * (2 : ℝ) ^ (U / 2) - s)) hl0
  have m3 := mul_nonneg hl1' (le_max_left 0 (b - s))
  have m4 := mul_nonneg hl0 (le_max_left 0 (b * (2 : ℝ) ^ (U / 2) - s))
  apply max_le <;> linarith

/-- E1 (NB (2), the chord): from the values at `0` and `U`, a linear bound valid at `min(t, U)` for all `t ≥ 0` -/
theorem chord (P : Par) {Z₀ s U B C : ℝ} (K L N : ℕ) (hU : 0 < U) (hC : 0 ≤ C)
    (h0 : fP P Z₀ s K L N 0 ≤ B) (hUb : fP P Z₀ s K L N U ≤ B + C * U) {t : ℝ} (ht : 0 ≤ t) :
    fP P Z₀ s K L N (min t U) ≤ B + C * t := by
  set l := min t U / U with hldef
  have hm0 : 0 ≤ min t U := le_min ht hU.le
  have hl0 : 0 ≤ l := div_nonneg hm0 hU.le
  have hl1 : l ≤ 1 := (div_le_one hU).mpr (min_le_right _ _)
  have hlU : l * U = min t U := div_mul_cancel₀ _ hU.ne'
  have hconv : fP P Z₀ s K L N (min t U) ≤ (1 - l) * fP P Z₀ s K L N 0 + l * fP P Z₀ s K L N U := by
    unfold fP
    rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
    apply Finset.sum_le_sum
    intro k _
    have hb : 0 ≤ Real.sqrt ((k : ℝ) / Z₀) := Real.sqrt_nonneg _
    have ha : 0 ≤ 2 * |coef P.w P.h ((k * N : ℕ) : ℤ)| * |coef P.p P.c ((k * L : ℕ) : ℤ)| := by positivity
    have h := conv_term (s := s) (U := U) hb hl0 hl1
    rw [hlU] at h
    have h' := mul_le_mul_of_nonneg_left h ha
    linarith
  have hl1' : 0 ≤ 1 - l := by linarith
  have e1 := mul_le_mul_of_nonneg_left h0 hl1'
  have e2 := mul_le_mul_of_nonneg_left hUb hl0
  have e3 := mul_le_mul_of_nonneg_left (min_le_left t U) hC
  have e4 : l * (B + C * U) = l * B + C * (l * U) := by ring
  rw [hlU] at e4
  nlinarith

/-! ## E2 -/

theorem coef_abs_natAbs (w h : ℝ) (k : ℕ) (n : ℤ) :
    |coef w h ((k * n.natAbs : ℕ) : ℤ)| = |coef w h ((k : ℤ) * n)| := by
  rcases Int.natAbs_eq n with hn | hn
  · have e : ((k * n.natAbs : ℕ) : ℤ) = (k : ℤ) * n := by rw [Nat.cast_mul]; linear_combination (-(k : ℤ)) * hn
    rw [e]
  · have e : ((k * n.natAbs : ℕ) : ℤ) = -((k : ℤ) * n) := by rw [Nat.cast_mul]; linear_combination (k : ℤ) * hn
    rw [e, coef_neg]

theorem rpow_quarter_pow4 {x : ℝ} (hx : 0 ≤ x) : (x ^ (1 / 4 : ℝ)) ^ 4 = x := by
  rw [← Real.rpow_natCast, ← Real.rpow_mul hx]; norm_num

theorem rpow_negquarter_pow4 {x : ℝ} (hx : 0 < x) : (x ^ (-(1 / 4 : ℝ))) ^ 4 = 1 / x := by
  rw [← Real.rpow_natCast, ← Real.rpow_mul hx.le]; norm_num; rw [Real.rpow_neg_one, inv_eq_one_div]

/-- E2: the clipped cost of the multiples of a primitive direction `(L, n)` in the box is `f_P(min(t_P, U_P))`,
`t_P = log₂ G_P · log₂ Z₀ / log₂ Z`, `U_P = ½ log₂(Z₀(L² + N²))`, `G_P = gcd(Z, L + nR)` -/
theorem clipped_dir {Z Z₀ : ℕ} {R : ℤ} (P : Par) (hZ : Z₀ ≤ Z) (hZ0 : 2 ≤ Z₀) (s : ℝ) (I L : ℕ) (n : ℤ)
    (hL : 1 ≤ L) (hn : n ≠ 0) (hcop : Int.gcd L n = 1) :
    (∑ k ∈ Icc 1 (min (I / L) (I / n.natAbs)),
        2 * wt P (((k * L : ℕ) : ℤ), (k : ℤ) * n) *
          max 0 (min (alpha Z R ((k * L : ℕ), (k : ℤ) * n)) (clip Z₀ ((k * L : ℕ), (k : ℤ) * n)) - s)) ≤
      fP P Z₀ s (min (I / L) (I / n.natAbs)) L n.natAbs
        (min (Real.logb 2 (Int.gcd (Z : ℤ) (L + n * R)) * Real.logb 2 Z₀ / Real.logb 2 Z)
             ((1 / 2) * Real.logb 2 ((Z₀ : ℝ) * ((L : ℝ) ^ 2 + (n : ℝ) ^ 2)))) := by
  have hZpos : 0 < Z := by omega
  have hZr : (2 : ℝ) ≤ Z := by exact_mod_cast (by omega : 2 ≤ Z)
  have hZ0r : (2 : ℝ) ≤ Z₀ := by exact_mod_cast hZ0
  have hZZ : (Z₀ : ℝ) ≤ Z := by exact_mod_cast hZ
  set G := Int.gcd (Z : ℤ) (L + n * R) with hGdef
  have hGZ : G ∣ Z := Int.ofNat_dvd.mp (Int.gcd_dvd_left _ _)
  have hGpos : 0 < G := Int.gcd_pos_of_ne_zero_left _ (by exact_mod_cast hZpos.ne')
  have hGr : (1 : ℝ) ≤ G := by exact_mod_cast hGpos
  have hGZr : (G : ℝ) ≤ Z := by exact_mod_cast Nat.le_of_dvd hZpos hGZ
  set tP := Real.logb 2 G * Real.logb 2 Z₀ / Real.logb 2 Z with htP
  set UP := (1 / 2) * Real.logb 2 ((Z₀ : ℝ) * ((L : ℝ) ^ 2 + (n : ℝ) ^ 2)) with hUP
  -- the exponent inequality: G·Z₀ ≤ 2^{tP}·Z
  have hz : 0 < Real.logb 2 (Z : ℝ) := Real.logb_pos (by norm_num) (by linarith)
  have hz0 : 0 < Real.logb 2 (Z₀ : ℝ) := Real.logb_pos (by norm_num) (by linarith)
  have ha0 : 0 ≤ Real.logb 2 (G : ℝ) := Real.logb_nonneg (by norm_num) hGr
  have haz : Real.logb 2 (G : ℝ) ≤ Real.logb 2 Z := Real.logb_le_logb_of_le (by norm_num) (by linarith) hGZr
  have hz0z : Real.logb 2 (Z₀ : ℝ) ≤ Real.logb 2 Z := Real.logb_le_logb_of_le (by norm_num) (by linarith) hZZ
  have hexpo : Real.logb 2 (G : ℝ) + Real.logb 2 Z₀ ≤ tP + Real.logb 2 Z := by
    rw [htP, div_add' _ _ _ hz.ne', le_div_iff₀ hz]
    nlinarith [mul_nonneg (sub_nonneg.mpr haz) (sub_nonneg.mpr hz0z)]
  have hGZ0 : (G : ℝ) * Z₀ ≤ (2 : ℝ) ^ tP * Z := by
    have h := Real.rpow_le_rpow_of_exponent_le (by norm_num : (1 : ℝ) ≤ 2) hexpo
    rwa [Real.rpow_add (by norm_num), Real.rpow_add (by norm_num), Real.rpow_logb (by norm_num) (by norm_num)
      (by linarith), Real.rpow_logb (by norm_num) (by norm_num) (by linarith),
      Real.rpow_logb (by norm_num) (by norm_num) (by linarith)] at h
  have hQ : 0 < (L : ℝ) ^ 2 + (n : ℝ) ^ 2 := by
    have : (1 : ℝ) ≤ L := by exact_mod_cast hL
    positivity
  unfold fP
  apply Finset.sum_le_sum
  intro k hk
  have hk1 : 1 ≤ k := (Finset.mem_Icc.mp hk).1
  have hkr : (1 : ℝ) ≤ k := by exact_mod_cast hk1
  have hw : wt P (((k * L : ℕ) : ℤ), (k : ℤ) * n) =
      |coef P.w P.h ((k * n.natAbs : ℕ) : ℤ)| * |coef P.p P.c ((k * L : ℕ) : ℤ)| := by
    unfold wt; rw [coef_abs_natAbs, mul_comm]
  -- A(x) = √(k/Z₀)·2^{x/2}
  set A : ℝ → ℝ := fun x => Real.sqrt ((k : ℝ) / Z₀) * (2 : ℝ) ^ (x / 2) with hA
  have hAmono : Monotone A := by
    intro x y hxy
    simp only [hA]
    exact mul_le_mul_of_nonneg_left
      (Real.rpow_le_rpow_of_exponent_le (by norm_num) (by linarith)) (Real.sqrt_nonneg _)
  have hAsq : ∀ x, A x = Real.sqrt ((k : ℝ) * (2 : ℝ) ^ x / Z₀) := by
    intro x
    simp only [hA]
    rw [mul_div_right_comm, Real.sqrt_mul (by positivity), Real.sqrt_eq_rpow ((2 : ℝ) ^ x),
      ← Real.rpow_mul (by norm_num)]
    ring_nf
  -- α ≤ A(tP)
  have hal : alpha Z R ((k * L : ℕ), (k : ℤ) * n) ≤ A tP := by
    unfold alpha
    simp only
    have e : rN Z R (((k * L : ℕ) : ℤ)) ((k : ℤ) * n) = rN Z R (L : ℤ) n / Nat.gcd k (rN Z R (L : ℤ) n) := by
      rw [← den_multiple hZpos R (L : ℤ) n k hk1]; push_cast; rfl
    rw [e]
    set r := rN Z R (L : ℤ) n with hr
    have hrG : r * G = Z := by
      rw [hr]; unfold rN; exact Nat.div_mul_cancel hGZ
    have hrpos : 0 < r := by
      rcases Nat.eq_zero_or_pos r with h | h
      · rw [h, zero_mul] at hrG; omega
      · exact h
    have hgk : Nat.gcd k r ≤ k := Nat.le_of_dvd (by omega) (Nat.gcd_dvd_left _ _)
    have hr' : r / Nat.gcd k r * Nat.gcd k r = r := Nat.div_mul_cancel (Nat.gcd_dvd_right _ _)
    set r' := r / Nat.gcd k r with hr'def
    have hr'pos : 0 < r' := by
      rcases Nat.eq_zero_or_pos r' with h | h
      · rw [h, zero_mul] at hr'; omega
      · exact h
    have hZle : Z ≤ k * G * r' := by
      calc Z = G * (r' * Nat.gcd k r) := by rw [hr', ← hrG, mul_comm]
        _ ≤ G * (r' * k) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ hgk)
        _ = k * G * r' := by ring
    have hZleR : (Z : ℝ) ≤ k * G * r' := by exact_mod_cast hZle
    have hr'R : (0 : ℝ) < r' := by exact_mod_cast hr'pos
    have h1 : (1 : ℝ) / r' ≤ k * G / Z := by
      rw [div_le_div_iff₀ hr'R (by linarith)]; linarith
    have h2 : (k : ℝ) * G / Z ≤ k * (2 : ℝ) ^ tP / Z₀ := by
      rw [div_le_div_iff₀ (by linarith) (by linarith)]
      have := mul_le_mul_of_nonneg_left hGZ0 (by linarith : (0 : ℝ) ≤ k)
      linarith
    rw [hAsq, one_div, ← Real.sqrt_inv, ← one_div]
    exact Real.sqrt_le_sqrt (h1.trans h2)
  -- clip ≤ A(UP) (equality, by fourth powers)
  have hcl : clip Z₀ ((k * L : ℕ), (k : ℤ) * n) ≤ A UP := by
    unfold clip
    simp only
    have hZ0p : (0 : ℝ) < Z₀ := by linarith
    have hX : (0 : ℝ) ≤ ((((k * L : ℕ) : ℤ) : ℝ) ^ 2 + (((k : ℤ) * n : ℤ) : ℝ) ^ 2) := by positivity
    have hlhs0 : 0 ≤ (Z₀ : ℝ) ^ (-(1 / 4 : ℝ)) *
        ((((k * L : ℕ) : ℤ) : ℝ) ^ 2 + (((k : ℤ) * n : ℤ) : ℝ) ^ 2) ^ (1 / 4 : ℝ) := by positivity
    have hrhs0 : 0 ≤ A UP := by simp only [hA]; positivity
    apply le_of_eq
    rw [← pow_left_inj₀ hlhs0 hrhs0 (by norm_num : (4 : ℕ) ≠ 0)]
    have e4 : ((2 : ℝ) ^ (UP / 2)) ^ 4 = (Z₀ : ℝ) * ((L : ℝ) ^ 2 + (n : ℝ) ^ 2) := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]
      have e : UP / 2 * ((4 : ℕ) : ℝ) = Real.logb 2 ((Z₀ : ℝ) * ((L : ℝ) ^ 2 + (n : ℝ) ^ 2)) := by
        rw [hUP]; push_cast; ring
      rw [e, Real.rpow_logb (by norm_num) (by norm_num) (by positivity)]
    have es : (Real.sqrt ((k : ℝ) / Z₀)) ^ 4 = ((k : ℝ) / Z₀) ^ 2 := by
      rw [show (Real.sqrt ((k : ℝ) / Z₀)) ^ 4 = ((Real.sqrt ((k : ℝ) / Z₀)) ^ 2) ^ 2 by ring,
        Real.sq_sqrt (by positivity)]
    have eX : ((((k * L : ℕ) : ℤ) : ℝ) ^ 2 + (((k : ℤ) * n : ℤ) : ℝ) ^ 2) =
        (k : ℝ) ^ 2 * ((L : ℝ) ^ 2 + (n : ℝ) ^ 2) := by push_cast; ring
    rw [mul_pow, rpow_negquarter_pow4 hZ0p, rpow_quarter_pow4 hX]
    simp only [hA]
    rw [mul_pow, es, e4, eX]
    field_simp
  have key : min (alpha Z R ((k * L : ℕ), (k : ℤ) * n)) (clip Z₀ ((k * L : ℕ), (k : ℤ) * n)) ≤
      A (min tP UP) := by
    have h := min_le_min hal hcl
    rcases le_total tP UP with htu | htu
    · rw [min_eq_left htu]; exact h.trans (min_le_left _ _)
    · rw [min_eq_right htu]; exact h.trans (min_le_right _ _)
  rw [hw]
  have hmax := max_le_max (le_refl (0 : ℝ)) (sub_le_sub_right key s)
  have hpos : 0 ≤ 2 * (|coef P.w P.h ((k * n.natAbs : ℕ) : ℤ)| * |coef P.p P.c ((k * L : ℕ) : ℤ)|) := by
    positivity
  have := mul_le_mul_of_nonneg_left hmax hpos
  simp only [hA] at this
  linarith

/-! ## E3 -/

/-- two box directions in one residue class modulo `q > 2I²` coincide (the determinant) -/
theorem box_class_unique {I q : ℕ} (hq : 2 * I ^ 2 < q) {R : ℤ} {P P' : ℕ × ℤ}
    (hP : P ∈ boxDirs I) (hP' : P' ∈ boxDirs I)
    (h1 : (q : ℤ) ∣ (P.1 : ℤ) + P.2 * R) (h2 : (q : ℤ) ∣ (P'.1 : ℤ) + P'.2 * R) : P = P' := by
  simp only [boxDirs, Finset.mem_filter, Finset.mem_product, Finset.mem_Icc] at hP hP'
  obtain ⟨⟨⟨hL1, hLI⟩, hn1, hnI⟩, hn0, hco⟩ := hP
  obtain ⟨⟨⟨hL1', hLI'⟩, hn1', hnI'⟩, hn0', hco'⟩ := hP'
  obtain ⟨L, n⟩ := P
  obtain ⟨L', n'⟩ := P'
  simp only at *
  have hdet : (q : ℤ) ∣ (L : ℤ) * n' - (L' : ℤ) * n := by
    have := dvd_sub (dvd_mul_of_dvd_left h1 n') (dvd_mul_of_dvd_left h2 n)
    convert this using 1; ring
  have hLr : (L : ℤ) ≤ I := by exact_mod_cast hLI
  have hLr' : (L' : ℤ) ≤ I := by exact_mod_cast hLI'
  have hL0 : (1 : ℤ) ≤ L := by exact_mod_cast hL1
  have hL0' : (1 : ℤ) ≤ L' := by exact_mod_cast hL1'
  have habs : |(L : ℤ) * n' - (L' : ℤ) * n| < q := by
    have hqI : (2 * (I : ℤ) ^ 2) < q := by exact_mod_cast hq
    rw [abs_lt]; constructor <;> nlinarith
  have hzero := Int.eq_zero_of_abs_lt_dvd hdet habs
  have heq : (L : ℤ) * n' = (L' : ℤ) * n := by linarith
  have hd1 : (L : ℤ) ∣ L' := by
    have : (L : ℤ) ∣ n * L' := ⟨n', by linarith⟩
    exact Int.dvd_of_dvd_mul_right_of_gcd_one this hco
  have hd2 : (L' : ℤ) ∣ L := by
    have : (L' : ℤ) ∣ n' * L := ⟨n, by linarith⟩
    exact Int.dvd_of_dvd_mul_right_of_gcd_one this hco'
  have hLL : (L : ℤ) = L' := Int.dvd_antisymm (by omega) (by omega) hd1 hd2
  have hnn : n' = n := by
    rw [hLL] at heq
    exact mul_left_cancel₀ (by omega) heq
  have : L = L' := by exact_mod_cast hLL
  rw [this, hnn]

/-- E3 corrected (`NOTES-B.md`): the frozen `joint` needs `0 ≤ θ` (false at `I = 0`, `θ < 0`) -/
theorem joint' {Z Z₀ : ℕ} {R : ℤ} (I Qmax : ℕ) (hQ : 2 * I ^ 2 ≤ Qmax) (hZ : Z₀ ≤ Z) (hZ0 : 2 ≤ Z₀)
    (h5 : ¬ 5 ∣ Z) (hR : IsCoprime R (Z : ℤ)) (C : ℕ × ℤ → ℝ) (θ : ℝ) (H : ℕ → ℝ) (hθ : 0 ≤ θ)
    (hC : ∀ P ∈ boxDirs I, 0 ≤ C P ∧ C P ≤ θ)
    (hH : ∀ q ∈ Icc 2 Qmax, IsPrimePow q → ¬ 5 ∣ q → ∀ v : ℤ, IsCoprime v (q : ℤ) →
      ∑ P ∈ (boxDirs I).filter (fun P => (q : ℤ) ∣ (P.1 : ℤ) + P.2 * v), C P ≤ H q) :
    ∑ P ∈ boxDirs I, C P * (Real.logb 2 (Int.gcd (Z : ℤ) (P.1 + P.2 * R)) * Real.logb 2 Z₀ / Real.logb 2 Z) ≤
      θ * Real.logb 2 Z₀ +
        ∑ q ∈ (Icc 2 Qmax).filter (fun q => IsPrimePow q ∧ ¬ 5 ∣ q), max 0 (H q - θ) * Real.logb 2 q.minFac := by
  have hZpos : 0 < Z := by omega
  have hZr : (2 : ℝ) ≤ Z := by exact_mod_cast (by omega : 2 ≤ Z)
  have hZ0r : (2 : ℝ) ≤ Z₀ := by exact_mod_cast hZ0
  have hZZ : (Z₀ : ℝ) ≤ Z := by exact_mod_cast hZ
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hlZ : 0 < Real.log (Z : ℝ) := Real.log_pos (by linarith)
  have hlZ0 : 0 < Real.log (Z₀ : ℝ) := Real.log_pos (by linarith)
  have hlZZ : Real.log (Z₀ : ℝ) ≤ Real.log Z := Real.log_le_log (by linarith) hZZ
  set Λ := ArithmeticFunction.vonMangoldt with hΛ
  have hΛ0 : ∀ q, 0 ≤ Λ q := fun q => ArithmeticFunction.vonMangoldt_nonneg
  set Gf : ℕ × ℤ → ℕ := fun P => Int.gcd (Z : ℤ) (P.1 + P.2 * R) with hGf
  have hGdvd : ∀ P, Gf P ∣ Z := fun P => Int.ofNat_dvd.mp (Int.gcd_dvd_left _ _)
  -- q ∣ G_P ↔ q ∣ L + nR, for q ∣ Z
  have hdvdiff : ∀ P (q : ℕ), q ∣ Z → (q ∣ Gf P ↔ (q : ℤ) ∣ (P.1 : ℤ) + P.2 * R) := by
    intro P q hq
    simp only [hGf, igcd, Nat.dvd_gcd_iff, Int.ofNat_dvd_left]
    exact ⟨fun h => h.2, fun h => ⟨hq, h⟩⟩
  -- log G_P as a sum over the divisors of Z
  have hlogG : ∀ P, Real.log (Gf P) = ∑ q ∈ Z.divisors, if q ∣ Gf P then Λ q else 0 := by
    intro P
    rw [← Finset.sum_filter, Nat.divisors_filter_dvd_of_dvd hZpos.ne' (hGdvd P)]
    exact (ArithmeticFunction.vonMangoldt_sum).symm
  -- the left side as μ'·Σ_q Λ(q)·S_q
  set μ' : ℝ := Real.log Z₀ / (Real.log 2 * Real.log Z) with hμ'
  have hμ0 : 0 ≤ μ' := by positivity
  set Sq : ℕ → ℝ := fun q => ∑ P ∈ boxDirs I, if q ∣ Gf P then C P else 0 with hSq
  have hLHS : ∑ P ∈ boxDirs I, C P * (Real.logb 2 (Int.gcd (Z : ℤ) (P.1 + P.2 * R)) * Real.logb 2 Z₀ /
      Real.logb 2 Z) = μ' * ∑ q ∈ Z.divisors, Λ q * Sq q := by
    have e1 : ∀ P, C P * (Real.logb 2 (Int.gcd (Z : ℤ) (P.1 + P.2 * R)) * Real.logb 2 Z₀ / Real.logb 2 Z) =
        μ' * (C P * Real.log (Gf P)) := by
      intro P
      simp only [Real.logb, hμ', hGf]
      field_simp
    simp_rw [e1, hlogG, hSq, Finset.mul_sum]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl; intro q _
    apply Finset.sum_congr rfl; intro P _
    split_ifs <;> ring
  -- the per-q bound
  have hq : ∀ q ∈ Z.divisors, Λ q * Sq q ≤
      Λ q * θ + (if q ≤ Qmax ∧ IsPrimePow q then Λ q * max 0 (H q - θ) else 0) := by
    intro q hqZ
    have hqZ' : q ∣ Z := Nat.dvd_of_mem_divisors hqZ
    by_cases hpp : IsPrimePow q
    swap
    · have : Λ q = 0 := by rw [hΛ, ArithmeticFunction.vonMangoldt_apply, if_neg hpp]
      rw [this]; simp
    have hS_eq : Sq q = ∑ P ∈ (boxDirs I).filter (fun P => (q : ℤ) ∣ (P.1 : ℤ) + P.2 * R), C P := by
      rw [Finset.sum_filter]
      apply Finset.sum_congr rfl; intro P _
      by_cases h : q ∣ Gf P
      · rw [if_pos h, if_pos ((hdvdiff P q hqZ').mp h)]
      · rw [if_neg h, if_neg (fun h' => h ((hdvdiff P q hqZ').mpr h'))]
    by_cases hqQ : q ≤ Qmax
    · rw [if_pos ⟨hqQ, hpp⟩]
      have hq2 : q ∈ Icc 2 Qmax := Finset.mem_Icc.mpr ⟨hpp.two_le, hqQ⟩
      have hq5 : ¬ 5 ∣ q := fun h => h5 (h.trans hqZ')
      have hRq : IsCoprime R (q : ℤ) := hR.of_isCoprime_of_dvd_right (Int.ofNat_dvd.mpr hqZ')
      have hb := hH q hq2 hpp hq5 R hRq
      rw [← hS_eq] at hb
      have : Sq q ≤ θ + max 0 (H q - θ) := by
        have := le_max_right 0 (H q - θ); linarith
      have := mul_le_mul_of_nonneg_left this (hΛ0 q)
      linarith
    · rw [if_neg (fun h => hqQ h.1), add_zero]
      apply mul_le_mul_of_nonneg_left _ (hΛ0 q)
      rw [hS_eq]
      have hcard : ((boxDirs I).filter (fun P => (q : ℤ) ∣ (P.1 : ℤ) + P.2 * R)).card ≤ 1 := by
        apply Finset.card_le_one.mpr
        intro P hP P' hP'
        rw [Finset.mem_filter] at hP hP'
        exact box_class_unique (by omega) hP.1 hP'.1 hP.2 hP'.2
      calc ∑ P ∈ (boxDirs I).filter (fun P => (q : ℤ) ∣ (P.1 : ℤ) + P.2 * R), C P
          ≤ ∑ P ∈ (boxDirs I).filter (fun P => (q : ℤ) ∣ (P.1 : ℤ) + P.2 * R), θ :=
            Finset.sum_le_sum (fun P hP => (hC P (Finset.mem_filter.mp hP).1).2)
        _ = ((boxDirs I).filter (fun P => (q : ℤ) ∣ (P.1 : ℤ) + P.2 * R)).card * θ := by
            rw [Finset.sum_const, nsmul_eq_mul]
        _ ≤ 1 * θ := mul_le_mul_of_nonneg_right (by exact_mod_cast hcard) hθ
        _ = θ := one_mul θ
  have hsum := Finset.sum_le_sum hq
  rw [Finset.sum_add_distrib, ← Finset.sum_mul, ArithmeticFunction.vonMangoldt_sum, ← Finset.sum_filter] at hsum
  -- the prime-power part, compared with the target set
  set T := (Icc 2 Qmax).filter (fun q => IsPrimePow q ∧ ¬ 5 ∣ q) with hT
  set Y := ∑ q ∈ Z.divisors.filter (fun q => q ≤ Qmax ∧ IsPrimePow q), Λ q * max 0 (H q - θ) with hY
  have hY0 : 0 ≤ Y := Finset.sum_nonneg (fun q _ => mul_nonneg (hΛ0 q) (le_max_left _ _))
  have hYT : Y ≤ ∑ q ∈ T, max 0 (H q - θ) * Real.log q.minFac := by
    rw [hY]
    calc ∑ q ∈ Z.divisors.filter (fun q => q ≤ Qmax ∧ IsPrimePow q), Λ q * max 0 (H q - θ)
        = ∑ q ∈ Z.divisors.filter (fun q => q ≤ Qmax ∧ IsPrimePow q), max 0 (H q - θ) * Real.log q.minFac := by
          apply Finset.sum_congr rfl; intro q hq'
          rw [Finset.mem_filter] at hq'
          rw [hΛ, ArithmeticFunction.vonMangoldt_apply, if_pos hq'.2.2, mul_comm]
      _ ≤ ∑ q ∈ T, max 0 (H q - θ) * Real.log q.minFac := by
          apply Finset.sum_le_sum_of_subset_of_nonneg
          · intro q hq'
            rw [Finset.mem_filter] at hq'
            rw [hT, Finset.mem_filter, Finset.mem_Icc]
            exact ⟨⟨hq'.2.2.two_le, hq'.2.1⟩, hq'.2.2,
              fun h => h5 (h.trans (Nat.dvd_of_mem_divisors hq'.1))⟩
          · intro q _ _
            apply mul_nonneg (le_max_left _ _)
            exact Real.log_nonneg (by exact_mod_cast (Nat.minFac_pos q))
  -- assemble
  rw [hLHS]
  have hμZ : μ' * (Real.log Z * θ) = θ * Real.logb 2 Z₀ := by
    simp only [hμ', Real.logb]; field_simp
  have hμ1 : μ' ≤ 1 / Real.log 2 := by
    rw [hμ', div_le_div_iff₀ (by positivity) hl2]; nlinarith
  have hTlog : ∑ q ∈ T, max 0 (H q - θ) * Real.logb 2 q.minFac =
      (∑ q ∈ T, max 0 (H q - θ) * Real.log q.minFac) / Real.log 2 := by
    rw [Finset.sum_div]; apply Finset.sum_congr rfl; intro q _; simp only [Real.logb]; ring
  rw [hTlog]
  have h1 := mul_le_mul_of_nonneg_left hsum hμ0
  have h2 : μ' * Y ≤ Y / Real.log 2 := by
    rw [div_eq_mul_one_div, mul_comm Y]; exact mul_le_mul_of_nonneg_right hμ1 hY0
  have h3 : Y / Real.log 2 ≤ (∑ q ∈ T, max 0 (H q - θ) * Real.log q.minFac) / Real.log 2 :=
    div_le_div_of_nonneg_right hYT hl2.le
  rw [mul_add] at h1
  linarith

/-! ## E4 -/

/-- the summand of `boxEx` as a function of the mode -/
noncomputable def boxF (P : Par) (s Z₀ : ℝ) (Z : ℕ) (R : ℤ) (ij : ℤ × ℤ) : ℝ :=
  if ij.1 ≠ 0 ∧ ij.2 ≠ 0 then wt P ij * max 0 (min (alpha Z R ij) (clip Z₀ ij) - s) else 0

theorem boxF_neg (P : Par) (s Z₀ : ℝ) (Z : ℕ) (R : ℤ) (ij : ℤ × ℤ) :
    boxF P s Z₀ Z R (-ij) = boxF P s Z₀ Z R ij := by
  obtain ⟨i, j⟩ := ij
  have hw : wt P (-(i, j)) = wt P (i, j) := by
    simp only [wt, Prod.fst_neg, Prod.snd_neg, coef_neg]
  have ha : alpha Z R (-(i, j)) = alpha Z R (i, j) := by
    simp only [alpha, rN, Prod.fst_neg, Prod.snd_neg]
    rw [show -i + -j * R = -(i + j * R) by ring, Int.gcd_neg]
  have hc : clip Z₀ (-(i, j)) = clip Z₀ (i, j) := by
    simp only [clip, Prod.fst_neg, Prod.snd_neg, Int.cast_neg, neg_sq]
  simp only [boxF, hw, ha, hc, Prod.fst_neg, Prod.snd_neg, neg_ne_zero]

/-- the box sum is twice its half `i > 0` -/
theorem boxEx_half (P : Par) (s Z₀ : ℝ) (I Z : ℕ) (R : ℤ) :
    boxEx P s Z₀ I Z R = 2 * ∑ ij ∈ ((Icc (-(I : ℤ)) I) ×ˢ (Icc (-(I : ℤ)) I)).filter
      (fun ij => 0 < ij.1 ∧ ij.2 ≠ 0), boxF P s Z₀ Z R ij := by
  set S := (Icc (-(I : ℤ)) I) ×ˢ (Icc (-(I : ℤ)) I) with hS
  have h0 : boxEx P s Z₀ I Z R = ∑ ij ∈ S, boxF P s Z₀ Z R ij := by
    unfold boxEx; rw [hS, Finset.sum_product]; rfl
  rw [h0, ← Finset.sum_filter_add_sum_filter_not S (fun ij => 0 < ij.1 ∧ ij.2 ≠ 0)]
  have hneg : ∑ ij ∈ S.filter (fun ij => ¬ (0 < ij.1 ∧ ij.2 ≠ 0)), boxF P s Z₀ Z R ij =
      ∑ ij ∈ S.filter (fun ij => ij.1 < 0 ∧ ij.2 ≠ 0), boxF P s Z₀ Z R ij := by
    symm
    apply Finset.sum_subset
    · intro ij h
      rw [Finset.mem_filter] at h ⊢
      exact ⟨h.1, fun h' => by omega⟩
    · intro ij h1 h2
      rw [Finset.mem_filter] at h1 h2
      unfold boxF
      rw [if_neg]
      intro h3
      apply h2
      refine ⟨h1.1, ?_, h3.2⟩
      have := h1.2
      have := h3.1
      omega
  have hswap : ∑ ij ∈ S.filter (fun ij => ij.1 < 0 ∧ ij.2 ≠ 0), boxF P s Z₀ Z R ij =
      ∑ ij ∈ S.filter (fun ij => 0 < ij.1 ∧ ij.2 ≠ 0), boxF P s Z₀ Z R ij := by
    apply Finset.sum_nbij' (fun ij => -ij) (fun ij => -ij)
    · intro ij h
      simp only [Finset.mem_coe, hS, Finset.mem_filter, Finset.mem_product, Finset.mem_Icc,
        Prod.fst_neg, Prod.snd_neg] at h ⊢
      omega
    · intro ij h
      simp only [Finset.mem_coe, hS, Finset.mem_filter, Finset.mem_product, Finset.mem_Icc,
        Prod.fst_neg, Prod.snd_neg] at h ⊢
      omega
    · intro ij _; simp
    · intro ij _; simp
    · intro ij _; exact (boxF_neg P s Z₀ Z R ij).symm
  rw [hneg, hswap]; ring

/-- the modes `i > 0` are the multiples `k·(L, n)` of the box directions -/
theorem half_eq_dirs (P : Par) (s Z₀ : ℝ) (I Z : ℕ) (R : ℤ) :
    ∑ ij ∈ ((Icc (-(I : ℤ)) I) ×ˢ (Icc (-(I : ℤ)) I)).filter (fun ij => 0 < ij.1 ∧ ij.2 ≠ 0),
        boxF P s Z₀ Z R ij =
      ∑ D ∈ boxDirs I, ∑ k ∈ Icc 1 (min (I / D.1) (I / D.2.natAbs)),
        boxF P s Z₀ Z R (((k * D.1 : ℕ) : ℤ), (k : ℤ) * D.2) := by
  have hsig := Finset.sum_sigma (boxDirs I) (fun D => Icc 1 (min (I / D.1) (I / D.2.natAbs)))
    (fun x : (Σ _ : ℕ × ℤ, ℕ) => boxF P s Z₀ Z R ((((x.2 * x.1.1 : ℕ) : ℤ)), (x.2 : ℤ) * x.1.2))
  simp only at hsig
  rw [← hsig]
  symm
  apply Finset.sum_nbij'
    (fun x : (Σ _ : ℕ × ℤ, ℕ) => ((((x.2 * x.1.1 : ℕ) : ℤ)), (x.2 : ℤ) * x.1.2))
    (fun ij : ℤ × ℤ => (⟨(ij.1.natAbs / Int.gcd ij.1 ij.2, ij.2 / (Int.gcd ij.1 ij.2 : ℤ)),
      Int.gcd ij.1 ij.2⟩ : Σ _ : ℕ × ℤ, ℕ))
  · rintro ⟨⟨L, n⟩, k⟩ h
    simp only [Finset.mem_sigma, boxDirs, Finset.mem_filter,
      Finset.mem_product, Finset.mem_Icc] at h
    obtain ⟨⟨⟨⟨hL1, hLI⟩, hn1, hnI⟩, hn0, hco⟩, hk1, hkK⟩ := h
    have hkL : k ≤ I / L := le_trans hkK (min_le_left _ _)
    have hkn : k ≤ I / n.natAbs := le_trans hkK (min_le_right _ _)
    have hkL' : k * L ≤ I := (Nat.le_div_iff_mul_le (by omega)).mp hkL
    have hna : 0 < n.natAbs := Int.natAbs_pos.mpr hn0
    have hkn' : k * n.natAbs ≤ I := (Nat.le_div_iff_mul_le hna).mp hkn
    have hkn'' : ((k : ℤ) * n).natAbs ≤ I := by rw [Int.natAbs_mul]; simpa using hkn'
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_Icc]
    refine ⟨⟨⟨?_, ?_⟩, ?_, ?_⟩, ?_, ?_⟩
    · have : (0 : ℤ) ≤ ((k * L : ℕ) : ℤ) := by positivity
      omega
    · exact_mod_cast hkL'
    · omega
    · omega
    · have : 1 ≤ k * L := Nat.mul_pos (by omega) (by omega)
      exact_mod_cast this
    · exact mul_ne_zero (by exact_mod_cast (by omega : k ≠ 0)) hn0
  · rintro ⟨i, j⟩ h
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_Icc] at h
    obtain ⟨⟨⟨hi1, hiI⟩, hj1, hjI⟩, hi0, hj0⟩ := h
    simp only [Finset.mem_sigma, boxDirs, Finset.mem_filter,
      Finset.mem_product, Finset.mem_Icc]
    set g := Int.gcd i j with hg
    have hgpos : 0 < g := Int.gcd_pos_of_ne_zero_left _ (by omega)
    have hgi : (g : ℤ) ∣ i := Int.gcd_dvd_left _ _
    have hgj : (g : ℤ) ∣ j := Int.gcd_dvd_right _ _
    have hgiN : g ∣ i.natAbs := Int.ofNat_dvd_left.mp hgi
    have hiN : (i.natAbs : ℤ) = i := Int.natAbs_of_nonneg hi0.le
    have hiI' : i.natAbs ≤ I := by omega
    have hjI' : j.natAbs ≤ I := by omega
    obtain ⟨a, ha⟩ := hgiN
    obtain ⟨b, hb⟩ := hgj
    have hapos : 0 < a := by
      rcases Nat.eq_zero_or_pos a with h | h
      · rw [h, mul_zero] at ha; omega
      · exact h
    have hdiv1 : i.natAbs / g = a := by rw [ha, Nat.mul_div_cancel_left _ hgpos]
    have hdiv2 : j / (g : ℤ) = b := by rw [hb, Int.mul_ediv_cancel_left _ (by exact_mod_cast hgpos.ne')]
    rw [hdiv1, hdiv2]
    have hb0 : b ≠ 0 := by rintro rfl; rw [mul_zero] at hb; exact hj0 hb
    have hjN : j.natAbs = g * b.natAbs := by rw [hb, Int.natAbs_mul]; simp
    have hco : Int.gcd (a : ℤ) b = 1 := by
      have h := Int.gcd_div_gcd_div_gcd (i := i) (j := j) (by omega)
      rw [← hg] at h
      have e1 : i / (g : ℤ) = a := by
        rw [← hiN, ha]; push_cast; rw [Int.mul_ediv_cancel_left _ (by exact_mod_cast hgpos.ne')]
      rw [e1, hdiv2] at h
      exact h
    refine ⟨⟨⟨⟨hapos, ?_⟩, ?_, ?_⟩, hb0, hco⟩, hgpos, ?_⟩
    · have : a ≤ g * a := Nat.le_mul_of_pos_left _ hgpos
      omega
    · have : b.natAbs ≤ g * b.natAbs := Nat.le_mul_of_pos_left _ hgpos
      omega
    · have : b.natAbs ≤ g * b.natAbs := Nat.le_mul_of_pos_left _ hgpos
      omega
    · apply le_min
      · exact (Nat.le_div_iff_mul_le hapos).mpr (by omega)
      · exact (Nat.le_div_iff_mul_le (Int.natAbs_pos.mpr hb0)).mpr (by omega)
  · rintro ⟨⟨L, n⟩, k⟩ h
    simp only [Finset.mem_sigma, boxDirs, Finset.mem_filter,
      Finset.mem_product, Finset.mem_Icc] at h
    obtain ⟨⟨⟨⟨hL1, hLI⟩, hn1, hnI⟩, hn0, hco⟩, hk1, hkK⟩ := h
    have hgk : Int.gcd (((k * L : ℕ) : ℤ)) ((k : ℤ) * n) = k := by
      rw [show (((k * L : ℕ) : ℤ)) = (k : ℤ) * (L : ℤ) by push_cast; ring, Int.gcd_mul_left, hco]
      simp
    simp only [hgk]
    have hk0 : (k : ℤ) ≠ 0 := by exact_mod_cast (by omega : k ≠ 0)
    have e1 : ((((k * L : ℕ) : ℤ)).natAbs) / k = L := by
      rw [Int.natAbs_natCast, Nat.mul_div_cancel_left _ (by omega)]
    have e2 : (k : ℤ) * n / (k : ℤ) = n := Int.mul_ediv_cancel_left _ hk0
    rw [e1, e2]
  · rintro ⟨i, j⟩ h
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_Icc] at h
    obtain ⟨⟨⟨hi1, hiI⟩, hj1, hjI⟩, hi0, hj0⟩ := h
    have hgi : (Int.gcd i j : ℤ) ∣ i := Int.gcd_dvd_left _ _
    have hgj : (Int.gcd i j : ℤ) ∣ j := Int.gcd_dvd_right _ _
    have hgiN : Int.gcd i j ∣ i.natAbs := Int.ofNat_dvd_left.mp hgi
    have hiN : (i.natAbs : ℤ) = i := Int.natAbs_of_nonneg hi0.le
    simp only [Prod.mk.injEq]
    constructor
    · rw [Nat.mul_div_cancel' hgiN, hiN]
    · exact Int.mul_ediv_cancel' hgj
  · intro x _; rfl

/-- E4 corrected (`NOTES-B.md`): the frozen `box_le` needs `0 ≤ θ` (false at `I = 0`, `θ < 0`) -/
theorem box_le' {Z Z₀ : ℕ} {R : ℤ} (P : Par) (I Qmax : ℕ) (hQ : 2 * I ^ 2 ≤ Qmax) (hZ : Z₀ ≤ Z)
    (hZ0 : 2 ≤ Z₀) (h5 : ¬ 5 ∣ Z) (hR : IsCoprime R (Z : ℤ)) (s : ℝ)
    (Bd Cd Ulo : ℕ × ℤ → ℝ) (θ : ℝ) (H : ℕ → ℝ) (hθ : 0 ≤ θ)
    (hU : ∀ D ∈ boxDirs I, 0 < Ulo D ∧ Ulo D ≤ (1 / 2) * Real.logb 2 ((Z₀ : ℝ) * ((D.1 : ℝ) ^ 2 + (D.2 : ℝ) ^ 2)))
    (hB : ∀ D ∈ boxDirs I, fP P Z₀ s (min (I / D.1) (I / D.2.natAbs)) D.1 D.2.natAbs 0 ≤ Bd D)
    (hBU : ∀ D ∈ boxDirs I,
      fP P Z₀ s (min (I / D.1) (I / D.2.natAbs)) D.1 D.2.natAbs
        ((1 / 2) * Real.logb 2 ((Z₀ : ℝ) * ((D.1 : ℝ) ^ 2 + (D.2 : ℝ) ^ 2))) ≤ Bd D + Cd D * Ulo D)
    (hC : ∀ D ∈ boxDirs I, 0 ≤ Cd D ∧ Cd D ≤ θ)
    (hH : ∀ q ∈ Icc 2 Qmax, IsPrimePow q → ¬ 5 ∣ q → ∀ v : ℤ, IsCoprime v (q : ℤ) →
      ∑ D ∈ (boxDirs I).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v), Cd D ≤ H q) :
    boxEx P s Z₀ I Z R ≤ ∑ D ∈ boxDirs I, Bd D + θ * Real.logb 2 Z₀ +
      ∑ q ∈ (Icc 2 Qmax).filter (fun q => IsPrimePow q ∧ ¬ 5 ∣ q), max 0 (H q - θ) * Real.logb 2 q.minFac := by
  have hZpos : 0 < Z := by omega
  have hZr : (2 : ℝ) ≤ Z := by exact_mod_cast (by omega : 2 ≤ Z)
  have hZ0r : (2 : ℝ) ≤ Z₀ := by exact_mod_cast hZ0
  set tP : ℕ × ℤ → ℝ := fun D =>
    Real.logb 2 (Int.gcd (Z : ℤ) (D.1 + D.2 * R)) * Real.logb 2 Z₀ / Real.logb 2 Z with htP
  have htP0 : ∀ D, 0 ≤ tP D := by
    intro D
    simp only [htP]
    have hG : (1 : ℝ) ≤ (Int.gcd (Z : ℤ) (D.1 + D.2 * R) : ℝ) := by
      exact_mod_cast Int.gcd_pos_of_ne_zero_left _ (by exact_mod_cast hZpos.ne')
    have h1 := Real.logb_nonneg (b := 2) (by norm_num) hG
    have h2 := Real.logb_nonneg (b := 2) (by norm_num) (by linarith : (1 : ℝ) ≤ Z₀)
    have h3 := Real.logb_nonneg (b := 2) (by norm_num) (by linarith : (1 : ℝ) ≤ Z)
    positivity
  have hdir : ∀ D ∈ boxDirs I, ∑ k ∈ Icc 1 (min (I / D.1) (I / D.2.natAbs)),
      2 * boxF P s Z₀ Z R (((k * D.1 : ℕ) : ℤ), (k : ℤ) * D.2) ≤ Bd D + Cd D * tP D := by
    intro D hD
    have hD' := hD
    simp only [boxDirs, Finset.mem_filter, Finset.mem_product, Finset.mem_Icc] at hD'
    obtain ⟨⟨⟨hL1, hLI⟩, hn1, hnI⟩, hn0, hco⟩ := hD'
    have hcl := clipped_dir (Z := Z) (Z₀ := Z₀) (R := R) P hZ hZ0 s I D.1 D.2 hL1 hn0 hco
    have hsum : ∑ k ∈ Icc 1 (min (I / D.1) (I / D.2.natAbs)),
        2 * boxF P s Z₀ Z R (((k * D.1 : ℕ) : ℤ), (k : ℤ) * D.2) =
        ∑ k ∈ Icc 1 (min (I / D.1) (I / D.2.natAbs)),
          2 * wt P (((k * D.1 : ℕ) : ℤ), (k : ℤ) * D.2) *
            max 0 (min (alpha Z R ((k * D.1 : ℕ), (k : ℤ) * D.2))
              (clip Z₀ ((k * D.1 : ℕ), (k : ℤ) * D.2)) - s) := by
      apply Finset.sum_congr rfl
      intro k hk
      have hk1 : 1 ≤ k := (Finset.mem_Icc.mp hk).1
      unfold boxF
      rw [if_pos ⟨by dsimp only; exact_mod_cast (Nat.mul_pos (by omega) (by omega) : 0 < k * D.1).ne',
        by dsimp only; exact mul_ne_zero (by exact_mod_cast (by omega : k ≠ 0)) hn0⟩]
      ring
    rw [hsum]
    refine hcl.trans ?_
    obtain ⟨hU0, hUle⟩ := hU D hD
    have hUP : 0 < (1 / 2) * Real.logb 2 ((Z₀ : ℝ) * ((D.1 : ℝ) ^ 2 + (D.2 : ℝ) ^ 2)) := lt_of_lt_of_le hU0 hUle
    have hCd := (hC D hD).1
    have hBU' : fP P Z₀ s (min (I / D.1) (I / D.2.natAbs)) D.1 D.2.natAbs
        ((1 / 2) * Real.logb 2 ((Z₀ : ℝ) * ((D.1 : ℝ) ^ 2 + (D.2 : ℝ) ^ 2))) ≤
        Bd D + Cd D * ((1 / 2) * Real.logb 2 ((Z₀ : ℝ) * ((D.1 : ℝ) ^ 2 + (D.2 : ℝ) ^ 2))) := by
      have := mul_le_mul_of_nonneg_left hUle hCd
      linarith [hBU D hD]
    exact chord P _ _ _ hUP hCd (hB D hD) hBU' (htP0 D)
  have hj := joint' (Z := Z) (Z₀ := Z₀) (R := R) I Qmax hQ hZ hZ0 h5 hR Cd θ H hθ hC hH
  rw [boxEx_half, half_eq_dirs, Finset.mul_sum]
  have hstep : ∀ D ∈ boxDirs I, 2 * ∑ k ∈ Icc 1 (min (I / D.1) (I / D.2.natAbs)),
      boxF P s Z₀ Z R (((k * D.1 : ℕ) : ℤ), (k : ℤ) * D.2) ≤ Bd D + Cd D * tP D := by
    intro D hD; rw [Finset.mul_sum]; exact hdir D hD
  calc ∑ D ∈ boxDirs I, 2 * ∑ k ∈ Icc 1 (min (I / D.1) (I / D.2.natAbs)),
        boxF P s Z₀ Z R (((k * D.1 : ℕ) : ℤ), (k : ℤ) * D.2)
      ≤ ∑ D ∈ boxDirs I, (Bd D + Cd D * tP D) := Finset.sum_le_sum hstep
    _ = ∑ D ∈ boxDirs I, Bd D + ∑ D ∈ boxDirs I, Cd D * tP D := Finset.sum_add_distrib
    _ ≤ _ := by
        have : ∑ D ∈ boxDirs I, Cd D * tP D ≤ θ * Real.logb 2 Z₀ +
            ∑ q ∈ (Icc 2 Qmax).filter (fun q => IsPrimePow q ∧ ¬ 5 ∣ q),
              max 0 (H q - θ) * Real.logb 2 q.minFac := hj
        linarith

end F12S.R6
