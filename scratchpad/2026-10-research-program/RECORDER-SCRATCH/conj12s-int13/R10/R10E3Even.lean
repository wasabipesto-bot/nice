import R10X2Median
import R10X3Gauss
import R10X1Cert

/-!
# Round 10, leg L10: E3 `even_evenq` (F §2.2 with FB §1)

An even digit `x = 2y` of base `4P + 1` with an end `≥ Eeven P` and the relation (3) `qY = 2Pa + t`, `Y = y³`, with
`q` even (so `q ∈ {2, 4, 6}` and `t` even), leaves only `q = 2`, `t = ±2`, i.e. `Y = Pa + ε`, `a` odd, `y` even.

The other cases contradict the certificate (1) (X1) with the median weights (X2):
- at `P ∤ h` the denominator of XII5 Lemma 8 is `r = P` (because `r ∣ m/d`, `d = gcd(x³, 4P) = 4`), so
  `|U(h)| ≤ √P/T` and the total cost is `≤ 2b√P/T² < .0641`;
- at `h = ±jP`, `1 ≤ j ≤ 7`: `r = 1`, `|U| = D_T(jY/(2P))`, `|V| ≤ 1`. For `q ∤ j`, `‖jY/(2P)‖ ≥ .16` and
  `D_T < 10⁻⁹`; for `j = lq`, `D_T ≤ (8/(3.14·l|t|))² ≤ 6.5/(lt)²`; for `|t| = 2`, `j = q`, `D_T(1/P) ≤ .84`;
  `2W(2P/b) ≤ .92`, `2W(4P/b) ≤ .51`, `2W(6P/b) ≤ .11` (F §2.2);
- so the right side of (1) is `≤ .0641 + .431 + 10⁻⁶ < 1/2`.

X1 (`cert1`) enters as the explicit hypothesis `e3_X1` (its frozen type) in `even_evenq_of`, discharged by
`cert1` (leg L2, imported) in `even_evenq`; X2 (`median_mass`, L3) and X3 (`lemma8`, L4) are imported.
Helpers carry `e3_`.
-/

namespace F12S.R10

open Real Finset F12S Lumen.Address

set_option maxRecDepth 100000

/-- the frozen type of X1 `cert1` (discharged by leg L2) -/
abbrev e3_X1 : Prop := ∀ {m x E : ℕ} {ε A lo hi : ℤ}, 2 ≤ m → Window m x E ε A lo hi → ∀ {T : ℕ}, 1 ≤ T →
    ∀ {k₀ : ℤ}, lo ≤ k₀ - T + 1 → k₀ + T - 1 ≤ hi →
    ∀ (S : Finset ℤ), (∀ a ∈ S, A ≤ a ∧ a ≤ A + E - 5) → ∀ (v : ℤ → ℝ), (∀ a, 0 ≤ v a) →
    ∑ a ∈ S, v a ≤ 1 →
    (∑ a ∈ S, v a) / 2 ≤
      (∑ h ∈ (Finset.Ioo (-2 * (m : ℤ)) (2 * m)).filter (fun h => h ≠ 0),
        Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucube m x T k₀ h‖ * ‖Vsq m x ε S v h‖) + 8 / ((m : ℝ) + 1) ^ 3

/-! ## Scalar facts -/

theorem e3_Fmin_nonneg (t : ℝ) : 0 ≤ Fmin t := by
  unfold Fmin
  split_ifs with h
  · have hπ := Real.pi_pos
    have ht0 := abs_nonneg t
    have h1 : Real.sin (π * |t|) = - Real.sin (π * (2 - |t|)) := by
      rw [show π * (2 - |t|) = 2 * π - π * |t| by ring, Real.sin_two_pi_sub]
      ring
    have h2 : Real.sin (π * (2 - |t|)) ≤ π * (2 - |t|) := Real.sin_le (by nlinarith)
    have h3 : -(2 - |t|) ≤ Real.sin (π * |t|) / π := by
      rw [le_div_iff₀ hπ]
      nlinarith
    apply div_nonneg _ (by norm_num)
    linarith
  · exact le_refl _

theorem e3_Fmin_le (t : ℝ) : Fmin t ≤ 1 / 2 := by
  unfold Fmin
  split_ifs with h
  · have hπ := Real.pi_pos
    have h2 : Real.sin (π * |t|) ≤ π * |t| := Real.sin_le (by positivity)
    have h3 : Real.sin (π * |t|) / π ≤ |t| := by
      rw [div_le_iff₀ hπ]
      linarith
    rw [div_le_iff₀ (by norm_num)]
    linarith
  · norm_num

theorem e3_Fmin_zero {t : ℝ} (h : 2 < |t|) : Fmin t = 0 := by
  unfold Fmin
  rw [if_neg (by linarith)]

theorem e3_Fmin_neg (t : ℝ) : Fmin (-t) = Fmin t := by
  unfold Fmin
  rw [abs_neg]

theorem e3_norm_eX (t : ℝ) : ‖eX t‖ = 1 := by
  unfold eX
  rw [Complex.norm_exp]
  simp

theorem e3_V_le (m x : ℕ) (ε : ℤ) (S : Finset ℤ) (v : ℤ → ℝ) (hv : ∀ a, 0 ≤ v a) (h : ℤ) :
    ‖Vsq m x ε S v h‖ ≤ ∑ a ∈ S, v a := by
  unfold Vsq
  refine (norm_sum_le _ _).trans (le_of_eq (Finset.sum_congr rfl fun a _ => ?_))
  rw [norm_mul, e3_norm_eX, mul_one, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (hv a)]

theorem e3_U_neg (m x T : ℕ) (k₀ h : ℤ) : ‖Ucube m x T k₀ (-h)‖ = ‖Ucube m x T k₀ h‖ := by
  have : Ucube m x T k₀ (-h) = (starRingEnd ℂ) (Ucube m x T k₀ h) := by
    unfold Ucube
    rw [map_sum]
    refine Finset.sum_congr rfl fun κ _ => ?_
    rw [map_mul, Complex.conj_ofReal]
    congr 1
    unfold eX
    rw [← Complex.exp_conj]
    congr 1
    simp only [map_mul, Complex.conj_ofReal, Complex.conj_I, map_ofNat]
    push_cast
    ring
  rw [this, Complex.norm_conj]

theorem e3_DT_nonneg (T : ℕ) (z : ℝ) : 0 ≤ DT T z := by
  unfold DT
  split_ifs <;> positivity

theorem e3_DT_le {T : ℕ} (z : ℝ) (hs : Real.sin (π * z) ≠ 0) :
    DT T z ≤ 1 / ((T : ℝ) ^ 2 * Real.sin (π * z) ^ 2) := by
  unfold DT
  rw [if_neg hs, div_pow, mul_pow]
  gcongr
  exact Real.sin_sq_le_one _

theorem e3_sin_sq_shift (u : ℝ) (N : ℤ) : Real.sin (π * (u + N)) ^ 2 = Real.sin (π * u) ^ 2 := by
  have hc := Real.sin_sq_add_cos_sq ((N : ℝ) * π)
  rw [Real.sin_int_mul_pi] at hc
  rw [show π * (u + N) = π * u + (N : ℝ) * π by ring, Real.sin_add, Real.sin_int_mul_pi]
  linear_combination (Real.sin (π * u)) ^ 2 * hc

/-- `sin(πδ) ≥ 3.14δ` for `0 < δ ≤ 1/1000` -/
theorem e3_sin_small {δ : ℝ} (h0 : 0 < δ) (h1 : δ ≤ 1 / 1000) : 3.14 * δ ≤ Real.sin (π * δ) := by
  have hπ1 := Real.pi_gt_d4
  have hπ2 := Real.pi_lt_d2
  have hy0 : 0 < π * δ := by positivity
  have hcube := Real.sin_gt_sub_cube hy0
  have hyb : π * δ ≤ 0.00315 := by nlinarith
  have hy2 : 3.1415 * δ ≤ π * δ := by nlinarith
  have hsq : (π * δ) ^ 2 ≤ 0.00315 ^ 2 := pow_le_pow_left₀ hy0.le hyb 2
  have h3 : (π * δ) ^ 3 ≤ (π * δ) * 0.00315 ^ 2 := by
    have := mul_le_mul_of_nonneg_left hsq hy0.le
    have e : (π * δ) ^ 3 = (π * δ) * (π * δ) ^ 2 := by ring
    linarith
  norm_num at h3 hy2 ⊢
  nlinarith

/-- `sin(πw) ≥ .32` on `[.16, .84]` -/
theorem e3_sin_mid {w : ℝ} (h0 : 0.16 ≤ w) (h1 : w ≤ 0.84) : 0.32 ≤ Real.sin (π * w) := by
  have hπ := Real.pi_pos
  have hπ0 : π ≠ 0 := Real.pi_ne_zero
  rcases le_total w (1 / 2) with h | h
  · have hl := Real.mul_le_sin (x := π * w) (by positivity) (by nlinarith)
    have e : 2 / π * (π * w) = 2 * w := by field_simp
    linarith
  · have hs : Real.sin (π * w) = Real.sin (π * (1 - w)) := by
      rw [show π * (1 - w) = π - π * w by ring, Real.sin_pi_sub]
    have hl := Real.mul_le_sin (x := π * (1 - w)) (by nlinarith) (by nlinarith)
    have e : 2 / π * (π * (1 - w)) = 2 * (1 - w) := by field_simp
    linarith

/-- `sin(πu) ≤ .7094` for `0 ≤ u ≤ .251` -/
theorem e3_sin_251 {u : ℝ} (h0 : 0 ≤ u) (h1 : u ≤ 0.251) : Real.sin (π * u) ≤ 0.7094 := by
  have hπ := Real.pi_pos
  have hπ2 := Real.pi_lt_d4
  have hmono : Real.sin (π * u) ≤ Real.sin (π / 4 + 0.001 * π) :=
    Real.sin_le_sin_of_le_of_le_pi_div_two (by nlinarith) (by nlinarith) (by nlinarith)
  rw [Real.sin_add, Real.sin_pi_div_four, Real.cos_pi_div_four] at hmono
  have hc := Real.cos_le_one (0.001 * π)
  have hs := Real.sin_le (show 0 ≤ 0.001 * π by positivity)
  have h2 := Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
  have h3 := Real.sqrt_nonneg 2
  have h4 : √2 ≤ 1.41422 := by nlinarith
  have h5 : Real.cos (0.001 * π) + Real.sin (0.001 * π) ≤ 1.0031416 := by linarith
  have h6 : √2 / 2 * Real.cos (0.001 * π) + √2 / 2 * Real.sin (0.001 * π) =
      √2 / 2 * (Real.cos (0.001 * π) + Real.sin (0.001 * π)) := by ring
  have h7 : √2 / 2 * (Real.cos (0.001 * π) + Real.sin (0.001 * π)) ≤ √2 / 2 * 1.0031416 :=
    mul_le_mul_of_nonneg_left h5 (by positivity)
  nlinarith

/-! ## The weights `2W(jP/b)` at `j = 2, 4, 6` -/

theorem e3_W2 {t : ℝ} (h1 : 0.4999 ≤ t) (h2 : t ≤ 0.5) : 2 * Fmin t ≤ 0.92 := by
  have hπ := Real.pi_gt_d2
  unfold Fmin
  rw [abs_of_nonneg (by linarith), if_pos (by linarith)]
  have hs := Real.sin_le_one (π * t)
  have : Real.sin (π * t) / π ≤ 1 / 3.14 := by
    rw [div_le_div_iff₀ (by linarith) (by norm_num)]
    nlinarith
  linarith

theorem e3_W4 {t : ℝ} (h1 : 0.9999 ≤ t) (h2 : t ≤ 1) : 2 * Fmin t ≤ 0.51 := by
  have hπ := Real.pi_pos
  unfold Fmin
  rw [abs_of_nonneg (by linarith), if_pos (by linarith)]
  have hs : Real.sin (π * t) = Real.sin (π * (1 - t)) := by
    rw [show π * (1 - t) = π - π * t by ring, Real.sin_pi_sub]
  have hl := Real.sin_le (show 0 ≤ π * (1 - t) by nlinarith)
  have : Real.sin (π * t) / π ≤ 1 - t := by
    rw [div_le_iff₀ hπ, hs]
    nlinarith
  linarith

theorem e3_W6 {t : ℝ} (h1 : 1.4999 ≤ t) (h2 : t ≤ 1.5) : 2 * Fmin t ≤ 0.11 := by
  have hπ := Real.pi_pos
  have hπ0 : π ≠ 0 := Real.pi_ne_zero
  have hπ2 := Real.pi_lt_d4
  unfold Fmin
  rw [abs_of_nonneg (by linarith), if_pos (by linarith)]
  have hs : Real.sin (π * t) = -Real.sin (π * (t - 1)) := by
    rw [show π * t = π * (t - 1) + π by ring, Real.sin_add_pi]
  have hl := Real.mul_le_sin (x := π * (t - 1)) (by nlinarith) (by nlinarith)
  have e : 2 / π * (π * (t - 1)) = 2 * (t - 1) := by field_simp
  have : Real.sin (π * t) / π ≤ -0.9998 / 3.1416 := by
    rw [hs, div_le_div_iff₀ hπ (by norm_num)]
    nlinarith
  linarith

/-! ## `D_T` at the frequencies `jP` -/

/-- `q ∤ j`: `‖jY/(2P)‖ ≥ .16`, so `D_T < 10⁻⁹` -/
theorem e3_D_tiny {P T q y j : ℕ} {a t : ℤ} (hP4 : 4000000 ≤ P) (hT : 1000000 ≤ T) (hq2 : 2 ≤ q) (hq6 : q ≤ 6)
    (hj1 : 1 ≤ j) (hj7 : j ≤ 7) (hqj : ¬ q ∣ j) (hco : Int.gcd a q = 1) (ht : |t| ≤ 12)
    (hrel : (q : ℤ) * (y : ℤ) ^ 3 = 2 * P * a + t) :
    DT T ((j : ℝ) * (y : ℝ) ^ 3 / (2 * P)) ≤ 1 / 10 ^ 9 := by
  have hqz : (0 : ℤ) < q := by exact_mod_cast (show 0 < q by omega)
  obtain ⟨N0, hN0⟩ : ∃ N0 : ℤ, N0 = ((j : ℤ) * a) / q := ⟨_, rfl⟩
  obtain ⟨r, hr⟩ : ∃ r : ℤ, r = ((j : ℤ) * a) % q := ⟨_, rfl⟩
  have hr0 : 0 ≤ r := hr ▸ Int.emod_nonneg _ (ne_of_gt hqz)
  have hrq : r < q := hr ▸ Int.emod_lt_of_pos _ hqz
  have hdec : (j : ℤ) * a = q * N0 + r := by rw [hr, hN0, Int.emod_def]; ring
  have hr1 : r ≠ 0 := by
    intro h0
    apply hqj
    have hd : (q : ℤ) ∣ (j : ℤ) * a := ⟨N0, by rw [hdec, h0]; ring⟩
    have hcop : IsCoprime (q : ℤ) a := (Int.isCoprime_iff_gcd_eq_one.mpr hco).symm
    exact Int.natCast_dvd_natCast.mp (hcop.dvd_of_dvd_mul_right hd)
  have hPr : (4000000 : ℝ) ≤ P := by exact_mod_cast hP4
  have hPpos : (0 : ℝ) < P := by linarith
  have hqr : (0 : ℝ) < q := by exact_mod_cast (show 0 < q by omega)
  have hrelR : (q : ℝ) * (y : ℝ) ^ 3 = 2 * P * a + t := by exact_mod_cast hrel
  have hdecR : (j : ℝ) * a = q * N0 + r := by exact_mod_cast hdec
  have htR : |(t : ℝ)| ≤ 12 := by exact_mod_cast ht
  have hjR : (j : ℝ) ≤ 7 := by exact_mod_cast hj7
  have hjt : |(j : ℝ) * t| ≤ 84 := by
    rw [abs_mul, Nat.abs_cast]
    nlinarith [abs_nonneg (t : ℝ)]
  obtain ⟨e, he⟩ : ∃ e : ℝ, e = (j : ℝ) * t / (2 * P) := ⟨_, rfl⟩
  have he1 : |e| ≤ 0.0001 := by
    rw [he, abs_div, abs_of_pos (by positivity : (0 : ℝ) < 2 * P), div_le_iff₀ (by positivity)]
    nlinarith
  have hz : (j : ℝ) * (y : ℝ) ^ 3 / (2 * P) = (r + e) / q + N0 := by
    have hy3 : (y : ℝ) ^ 3 = (2 * P * a + t) / q := by
      rw [eq_div_iff hqr.ne']
      linarith
    have hN : (N0 : ℝ) = ((j : ℝ) * a - r) / q := by
      rw [eq_div_iff hqr.ne']
      linarith
    rw [hy3, hN, he]
    field_simp
    ring
  obtain ⟨w, hw⟩ : ∃ w : ℝ, w = (r + e) / q := ⟨_, rfl⟩
  have hr1' : (1 : ℝ) ≤ r := by exact_mod_cast (show 1 ≤ r by omega)
  have hrq' : (r : ℝ) ≤ q - 1 := by exact_mod_cast (show r ≤ (q : ℤ) - 1 by omega)
  have hq6' : (q : ℝ) ≤ 6 := by exact_mod_cast hq6
  have he2 := abs_le.mp he1
  have hw0 : 0.16 ≤ w := by
    rw [hw, le_div_iff₀ hqr]
    linarith
  have hw1 : w ≤ 0.84 := by
    rw [hw, div_le_iff₀ hqr]
    linarith
  have hs := e3_sin_mid hw0 hw1
  have hsq : Real.sin (π * ((j : ℝ) * (y : ℝ) ^ 3 / (2 * P))) ^ 2 = Real.sin (π * w) ^ 2 := by
    rw [hz, ← hw]
    exact e3_sin_sq_shift w N0
  have hs2 : (0.32 : ℝ) ^ 2 ≤ Real.sin (π * w) ^ 2 := pow_le_pow_left₀ (by norm_num) hs 2
  have hsne : Real.sin (π * ((j : ℝ) * (y : ℝ) ^ 3 / (2 * P))) ≠ 0 := by
    intro h0
    rw [h0] at hsq
    nlinarith
  have hT' : (1000000 : ℝ) ≤ T := by exact_mod_cast hT
  have hT2 : (1000000 : ℝ) ^ 2 ≤ (T : ℝ) ^ 2 := pow_le_pow_left₀ (by norm_num) hT' 2
  refine (e3_DT_le _ hsne).trans ?_
  rw [hsq]
  apply one_div_le_one_div_of_le (by norm_num)
  have := mul_le_mul hT2 hs2 (by norm_num) (by positivity)
  nlinarith

/-- `j = lq`: `D_T(jY/(2P)) ≤ 6.5/(lt)²` -/
theorem e3_D_mult {P T q y l : ℕ} {a t : ℤ} (hP4 : 4000000 ≤ P) (h4T : P ≤ 4 * T) (hl : 1 ≤ l) (hq : 1 ≤ q)
    (ht0 : t ≠ 0) (hlt : (l : ℤ) * |t| ≤ 84) (hrel : (q : ℤ) * (y : ℤ) ^ 3 = 2 * P * a + t) :
    DT T (((l * q : ℕ) : ℝ) * (y : ℝ) ^ 3 / (2 * P)) ≤ 6.5 / ((l : ℝ) ^ 2 * (t : ℝ) ^ 2) := by
  have hPr : (4000000 : ℝ) ≤ P := by exact_mod_cast hP4
  have hPpos : (0 : ℝ) < P := by linarith
  have hqr : (0 : ℝ) < q := by exact_mod_cast (show 0 < q by omega)
  have hlr : (1 : ℝ) ≤ l := by exact_mod_cast hl
  have hrelR : (q : ℝ) * (y : ℝ) ^ 3 = 2 * P * a + t := by exact_mod_cast hrel
  have htr : (t : ℝ) ≠ 0 := by exact_mod_cast ht0
  obtain ⟨δ, hδ⟩ : ∃ δ : ℝ, δ = (l : ℝ) * t / (2 * P) := ⟨_, rfl⟩
  have hz : ((l * q : ℕ) : ℝ) * (y : ℝ) ^ 3 / (2 * P) = δ + ((l * a : ℤ) : ℝ) := by
    have hy3 : (y : ℝ) ^ 3 = (2 * P * a + t) / q := by
      rw [eq_div_iff hqr.ne']
      linarith
    rw [hy3, hδ]
    push_cast
    field_simp
    ring
  have hδabs : |δ| = (l : ℝ) * |(t : ℝ)| / (2 * P) := by
    rw [hδ, abs_div, abs_mul, Nat.abs_cast, abs_of_pos (by positivity : (0 : ℝ) < 2 * P)]
  have htpos : 0 < |(t : ℝ)| := abs_pos.mpr htr
  have hδ0 : 0 < |δ| := by rw [hδabs]; positivity
  have hltR : (l : ℝ) * |(t : ℝ)| ≤ 84 := by exact_mod_cast hlt
  have hδ1 : |δ| ≤ 1 / 1000 := by
    rw [hδabs, div_le_iff₀ (by positivity)]
    nlinarith
  have hs := e3_sin_small hδ0 hδ1
  have hsq : Real.sin (π * (((l * q : ℕ) : ℝ) * (y : ℝ) ^ 3 / (2 * P))) ^ 2 = Real.sin (π * |δ|) ^ 2 := by
    rw [hz, e3_sin_sq_shift]
    rcases abs_choice δ with h | h
    · rw [h]
    · rw [h, mul_neg, Real.sin_neg, neg_sq]
  have hs2 : (3.14 * |δ|) ^ 2 ≤ Real.sin (π * |δ|) ^ 2 := pow_le_pow_left₀ (by positivity) hs 2
  have hsne : Real.sin (π * (((l * q : ℕ) : ℝ) * (y : ℝ) ^ 3 / (2 * P))) ≠ 0 := by
    intro h0
    rw [h0] at hsq
    have : 0 < (3.14 * |δ|) ^ 2 := by positivity
    nlinarith
  have hkey : |δ| ^ 2 * (4 * (P : ℝ) ^ 2) = (l : ℝ) ^ 2 * (t : ℝ) ^ 2 := by
    rw [hδabs, div_pow, mul_pow, sq_abs]
    field_simp
    ring
  have hPT : (P : ℝ) ^ 2 ≤ 16 * (T : ℝ) ^ 2 := by
    have : (P : ℝ) ≤ 4 * T := by exact_mod_cast h4T
    nlinarith
  have hT0 : (0 : ℝ) < T := by
    have : (P : ℝ) ≤ 4 * T := by exact_mod_cast h4T
    linarith
  refine (e3_DT_le _ hsne).trans ?_
  have hsp : 0 < Real.sin (π * |δ|) ^ 2 := lt_of_lt_of_le (by positivity) hs2
  have ht2p : (0 : ℝ) < (t : ℝ) ^ 2 := lt_of_le_of_ne (sq_nonneg _) (Ne.symm (pow_ne_zero 2 htr))
  rw [hsq, div_le_div_iff₀ (mul_pos (pow_pos hT0 2) hsp) (mul_pos (by positivity) ht2p)]
  have h3 : (T : ℝ) ^ 2 * (3.14 * |δ|) ^ 2 ≤ (T : ℝ) ^ 2 * Real.sin (π * |δ|) ^ 2 :=
    mul_le_mul_of_nonneg_left hs2 (sq_nonneg _)
  have h4 : (P : ℝ) ^ 2 * |δ| ^ 2 ≤ 16 * (T : ℝ) ^ 2 * |δ| ^ 2 := mul_le_mul_of_nonneg_right hPT (sq_nonneg _)
  nlinarith

/-- `|t| = 2`, `j = q`: `D_T(1/P) ≤ .84` -/
theorem e3_D_two {P T q y : ℕ} {a t : ℤ} (hP4 : 4000000 ≤ P) (h4T : P ≤ 4 * T) (hT251 : 1000 * T ≤ 251 * P)
    (hq : 1 ≤ q) (ht2 : |t| = 2) (hrel : (q : ℤ) * (y : ℤ) ^ 3 = 2 * P * a + t) :
    DT T ((q : ℝ) * (y : ℝ) ^ 3 / (2 * P)) ≤ 0.84 := by
  have hPr : (4000000 : ℝ) ≤ P := by exact_mod_cast hP4
  have hPpos : (0 : ℝ) < P := by linarith
  have hqr : (0 : ℝ) < q := by exact_mod_cast (show 0 < q by omega)
  have hrelR : (q : ℝ) * (y : ℝ) ^ 3 = 2 * P * a + t := by exact_mod_cast hrel
  have h4TR : (P : ℝ) ≤ 4 * T := by exact_mod_cast h4T
  have hT251R : 1000 * (T : ℝ) ≤ 251 * P := by exact_mod_cast hT251
  have hT0 : (0 : ℝ) < T := by linarith
  obtain ⟨ε, hε, hte⟩ : ∃ ε : ℤ, (ε = 1 ∨ ε = -1) ∧ t = 2 * ε := by
    rcases (abs_eq (by norm_num : (0 : ℤ) ≤ 2)).mp ht2 with h | h
    · exact ⟨1, Or.inl rfl, by rw [h]; norm_num⟩
    · exact ⟨-1, Or.inr rfl, by rw [h]; norm_num⟩
  have hεsq : ∀ u : ℝ, Real.sin (u * ε) ^ 2 = Real.sin u ^ 2 := by
    intro u
    rcases hε with h | h <;> rw [h] <;> push_cast <;> simp [Real.sin_neg]
  obtain ⟨z, hz⟩ : ∃ z : ℝ, z = (q : ℝ) * (y : ℝ) ^ 3 / (2 * P) := ⟨_, rfl⟩
  have hzz : z = 1 / P * ε + a := by
    have hy3 : (y : ℝ) ^ 3 = (2 * P * a + t) / q := by
      rw [eq_div_iff hqr.ne']
      linarith
    rw [hz, hy3, hte]
    push_cast
    field_simp
    ring
  have hTz : (T : ℝ) * z = T / P * ε + ((T * a : ℤ) : ℝ) := by
    rw [hzz]
    push_cast
    ring
  have hs1 : Real.sin (π * T * z) ^ 2 = Real.sin (π * (T / P)) ^ 2 := by
    rw [show π * T * z = π * (T * z) by ring, hTz, e3_sin_sq_shift, ← mul_assoc, hεsq]
  have hs2 : Real.sin (π * z) ^ 2 = Real.sin (π * (1 / P)) ^ 2 := by
    rw [hzz, e3_sin_sq_shift, ← mul_assoc, hεsq]
  have hd0 : (0 : ℝ) < 1 / P := by positivity
  have hd1 : (1 : ℝ) / P ≤ 1 / 1000 := by
    rw [div_le_div_iff₀ hPpos (by norm_num)]
    linarith
  have hsm := e3_sin_small hd0 hd1
  have hc : 3.14 * (1 / (P : ℝ)) * P = 3.14 := by field_simp
  have hu0 : 0 ≤ (T : ℝ) / P := by positivity
  have hu1 : (T : ℝ) / P ≤ 0.251 := by
    rw [div_le_iff₀ hPpos]
    linarith
  have hb := e3_sin_251 hu0 hu1
  have hb0 : 0 ≤ Real.sin (π * (T / P)) :=
    Real.sin_nonneg_of_nonneg_of_le_pi (by positivity) (by nlinarith [Real.pi_pos])
  have hsz : Real.sin (π * z) ≠ 0 := by
    intro h0
    rw [h0] at hs2
    have : 0 < 3.14 * (1 / (P : ℝ)) := by positivity
    nlinarith
  rw [← hz]
  unfold DT
  have hsp : 0 < Real.sin (π * (1 / P)) ^ 2 := pow_pos (lt_of_lt_of_le (by positivity) hsm) 2
  rw [if_neg hsz, div_pow, mul_pow, hs1, hs2, div_le_iff₀ (mul_pos (pow_pos hT0 2) hsp)]
  have hTc : 0.785 ≤ (T : ℝ) * (3.14 * (1 / (P : ℝ))) := by
    have h1 : 0 ≤ 3.14 * (1 / (P : ℝ)) := by positivity
    nlinarith
  have hTs : (T : ℝ) * (3.14 * (1 / (P : ℝ))) ≤ T * Real.sin (π * (1 / P)) :=
    mul_le_mul_of_nonneg_left hsm hT0.le
  have hsq1 : Real.sin (π * (T / P)) ^ 2 ≤ 0.7094 ^ 2 := pow_le_pow_left₀ hb0 hb 2
  have hsq2 : (0.785 : ℝ) ^ 2 ≤ ((T : ℝ) * Real.sin (π * (1 / P))) ^ 2 :=
    pow_le_pow_left₀ (by norm_num) (hTc.trans hTs) 2
  nlinarith

/-! ## The frequencies of XII5 Lemma 8 -/

/-- at `P ∤ k` (and `x` even, `P ∤ x`), the denominator is `r = P`, so `|U(k)| ≤ √P/T` -/
theorem e3_nondiv {P x T : ℕ} (hP : P.Prime) (hx1 : 1 ≤ x) (hev : Even x) (hPx : ¬ P ∣ x) (hT1 : 1 ≤ T)
    (hTP : T < P) (k₀ : ℤ) {k : ℕ} (hk1 : 1 ≤ k) (hk2 : k ≤ 2 * (4 * P) - 1) (hPk : ¬ P ∣ k) :
    ‖Ucube (4 * P) x T k₀ k‖ ≤ √(P : ℝ) / T := by
  have hP2 := hP.two_le
  have h8 := lemma8 (m := 4 * P) (x := x) (T := T) (by omega) hx1 hT1 k₀ (h := k) hk1 hk2
  dsimp only at h8
  obtain ⟨-, h2, -, -⟩ := h8
  set g := Nat.gcd (4 * P) k with hg
  set ℓ := 4 * P / g with hℓ
  set e := Nat.gcd ℓ (x ^ 3) with he
  set r := ℓ / e with hr
  have hℓg : ℓ * g = 4 * P := Nat.div_mul_cancel (Nat.gcd_dvd_left _ _)
  have hre : r * e = ℓ := Nat.div_mul_cancel (Nat.gcd_dvd_left _ _)
  have hPℓ : P ∣ ℓ := by
    have : P ∣ ℓ * g := hℓg ▸ dvd_mul_left P 4
    rcases (Nat.Prime.dvd_mul hP).mp this with h | h
    · exact h
    · exact absurd (h.trans (Nat.gcd_dvd_right _ _)) hPk
  have hPe : ¬ P ∣ e := fun h => hPx (hP.dvd_of_dvd_pow (h.trans (Nat.gcd_dvd_right _ _)))
  have hPr : P ∣ r := by
    have : P ∣ r * e := hre ▸ hPℓ
    rcases (Nat.Prime.dvd_mul hP).mp this with h | h
    · exact h
    · exact absurd h hPe
  obtain ⟨c, hc⟩ := hPℓ
  have hcg : c * g = 4 := by
    apply Nat.eq_of_mul_eq_mul_left hP.pos
    rw [← mul_assoc, ← hc, hℓg]
    ring
  have h4x : 4 ∣ x ^ 3 := by
    obtain ⟨y, hy⟩ := hev
    exact ⟨2 * y ^ 3, by rw [hy]; ring⟩
  have hcx : c ∣ x ^ 3 := (Dvd.intro g hcg).trans h4x
  have hcℓ : c ∣ ℓ := ⟨P, by rw [hc]; ring⟩
  have hce : c ∣ e := Nat.dvd_gcd hcℓ hcx
  obtain ⟨d, hd⟩ := hce
  have hc0 : 0 < c := by
    rcases Nat.eq_zero_or_pos c with h | h
    · rw [h, zero_mul] at hcg; omega
    · exact h
  have hrd : r * d = P := by
    apply Nat.eq_of_mul_eq_mul_left hc0
    calc c * (r * d) = r * (c * d) := by ring
      _ = r * e := by rw [hd]
      _ = ℓ := hre
      _ = c * P := by rw [hc]; ring
  have hrpos : 0 < r := by
    rcases Nat.eq_zero_or_pos r with h | h
    · rw [h, zero_mul] at hrd; omega
    · exact h
  have hrP : r ≤ P := Nat.le_of_dvd hP.pos ⟨d, hrd.symm⟩
  have hPr' : P ≤ r := Nat.le_of_dvd hrpos hPr
  refine (h2 (by omega)).trans ?_
  gcongr

/-- at `k = jP`, `1 ≤ j ≤ 7`, and `x` even, `r = 1` and `|U| = D_T(k x³/m²)` -/
theorem e3_div {P x T : ℕ} (hP : P.Prime) (hx1 : 1 ≤ x) (hev : Even x) (hT1 : 1 ≤ T) (k₀ : ℤ) {j : ℕ}
    (hj1 : 1 ≤ j) (hj7 : j ≤ 7) :
    ‖Ucube (4 * P) x T k₀ ((j * P : ℕ) : ℤ)‖ =
      DT T (((j * P : ℕ) : ℝ) * (x : ℝ) ^ 3 / ((4 * P : ℕ) : ℝ) ^ 2) := by
  have hP2 := hP.two_le
  have hk1 : 1 ≤ j * P := by nlinarith
  have hk2 : j * P ≤ 2 * (4 * P) - 1 := by
    have : j * P ≤ 7 * P := Nat.mul_le_mul_right _ hj7
    omega
  have h8 := lemma8 (m := 4 * P) (x := x) (T := T) (by omega) hx1 hT1 k₀ (h := j * P) hk1 hk2
  dsimp only at h8
  obtain ⟨-, -, -, h4⟩ := h8
  apply h4
  set g := Nat.gcd (4 * P) (j * P) with hg
  set ℓ := 4 * P / g with hℓ
  have hℓg : ℓ * g = 4 * P := Nat.div_mul_cancel (Nat.gcd_dvd_left _ _)
  have hPg : P ∣ g := Nat.dvd_gcd (dvd_mul_left P 4) (dvd_mul_left P j)
  obtain ⟨c, hc⟩ := hPg
  have hℓc : ℓ * c = 4 := by
    apply Nat.eq_of_mul_eq_mul_right hP.pos
    rw [← hℓg, hc]
    ring
  have hℓpos : 0 < ℓ := by
    rcases Nat.eq_zero_or_pos ℓ with h | h
    · rw [h, zero_mul] at hℓc; omega
    · exact h
  have h4x : 4 ∣ x ^ 3 := by
    obtain ⟨y, hy⟩ := hev
    exact ⟨2 * y ^ 3, by rw [hy]; ring⟩
  have hℓx : ℓ ∣ x ^ 3 := (Dvd.intro c hℓc).trans h4x
  rw [Nat.gcd_eq_left hℓx, Nat.div_self hℓpos]

/-! ## The terms `2W(jP/b)·D_T(jY/(2P))` -/

/-- the contribution of the pair `h = ±jP` -/
noncomputable def e3_term (P T y j : ℕ) : ℝ :=
  2 * Fmin ((j : ℝ) * P / (4 * P + 1)) * DT T ((j : ℝ) * (y : ℝ) ^ 3 / (2 * P))

theorem e3_T_tiny {P T q y j : ℕ} {a t : ℤ} (hP4 : 4000000 ≤ P) (hT : 1000000 ≤ T) (hq2 : 2 ≤ q) (hq6 : q ≤ 6)
    (hj1 : 1 ≤ j) (hj7 : j ≤ 7) (hqj : ¬ q ∣ j) (hco : Int.gcd a q = 1) (ht : |t| ≤ 12)
    (hrel : (q : ℤ) * (y : ℤ) ^ 3 = 2 * P * a + t) : e3_term P T y j ≤ 1 / 10 ^ 9 := by
  unfold e3_term
  have hD := e3_D_tiny hP4 hT hq2 hq6 hj1 hj7 hqj hco ht hrel
  have hW := e3_Fmin_le ((j : ℝ) * P / (4 * P + 1))
  have hW0 := e3_Fmin_nonneg ((j : ℝ) * P / (4 * P + 1))
  calc 2 * Fmin ((j : ℝ) * P / (4 * P + 1)) * DT T ((j : ℝ) * (y : ℝ) ^ 3 / (2 * P)) ≤ 1 * (1 / 10 ^ 9) :=
        mul_le_mul (by linarith) hD (e3_DT_nonneg _ _) (by norm_num)
    _ = 1 / 10 ^ 9 := by norm_num

theorem e3_T_mult {P T q y j l : ℕ} {a t : ℤ} (hP4 : 4000000 ≤ P) (h4T : P ≤ 4 * T) (hl : 1 ≤ l) (hq : 1 ≤ q)
    (hj : j = l * q) (ht4 : 4 ≤ |t|) (hlt : (l : ℤ) * |t| ≤ 84) (hrel : (q : ℤ) * (y : ℤ) ^ 3 = 2 * P * a + t)
    {w : ℝ} (hW : 2 * Fmin ((j : ℝ) * P / (4 * P + 1)) ≤ w) :
    e3_term P T y j ≤ w * (6.5 / (16 * (l : ℝ) ^ 2)) := by
  unfold e3_term
  subst hj
  have ht0 : t ≠ 0 := by
    intro h
    rw [h] at ht4
    norm_num at ht4
  have hD := e3_D_mult (T := T) hP4 h4T hl hq ht0 hlt hrel
  have hlr : (1 : ℝ) ≤ l := by exact_mod_cast hl
  have ht4R : (4 : ℝ) ≤ |(t : ℝ)| := by exact_mod_cast ht4
  have ht16 : (16 : ℝ) ≤ (t : ℝ) ^ 2 := by
    rw [← sq_abs]
    nlinarith
  have hD' : DT T (((l * q : ℕ) : ℝ) * (y : ℝ) ^ 3 / (2 * P)) ≤ 6.5 / (16 * (l : ℝ) ^ 2) := by
    refine hD.trans ?_
    apply div_le_div_of_nonneg_left (by norm_num) (by positivity)
    nlinarith
  have hW0 := e3_Fmin_nonneg (((l * q : ℕ) : ℝ) * P / (4 * P + 1))
  exact mul_le_mul hW hD' (e3_DT_nonneg _ _) (by linarith)

theorem e3_T_two {P T q y j : ℕ} {a t : ℤ} (hP4 : 4000000 ≤ P) (h4T : P ≤ 4 * T) (hT251 : 1000 * T ≤ 251 * P)
    (hq : 1 ≤ q) (hj : j = q) (ht2 : |t| = 2) (hrel : (q : ℤ) * (y : ℤ) ^ 3 = 2 * P * a + t)
    {w : ℝ} (hW : 2 * Fmin ((j : ℝ) * P / (4 * P + 1)) ≤ w) :
    e3_term P T y j ≤ w * 0.84 := by
  unfold e3_term
  subst hj
  have hD := e3_D_two (T := T) hP4 h4T hT251 hq ht2 hrel
  have hW0 := e3_Fmin_nonneg ((j : ℝ) * P / (4 * P + 1))
  exact mul_le_mul hW hD (e3_DT_nonneg _ _) (by linarith)

/-- the sum of the fourteen terms at `h = ±jP` -/
theorem e3_numeric {P T q y : ℕ} {a t : ℤ} (hP4 : 4000000 ≤ P) (hT : 1000000 ≤ T) (h4T : P ≤ 4 * T)
    (hT251 : 1000 * T ≤ 251 * P) (hq : q = 2 ∨ q = 4 ∨ q = 6) (hco : Int.gcd a q = 1) (ht12 : |t| ≤ 12)
    (htc : |t| = 2 ∨ 4 ≤ |t|) (hnot : ¬ (q = 2 ∧ |t| = 2)) (hrel : (q : ℤ) * (y : ℤ) ^ 3 = 2 * P * a + t) :
    ∑ j ∈ range 7, e3_term P T y (j + 1) ≤ 0.431 := by
  have hPr : (4000000 : ℝ) ≤ P := by exact_mod_cast hP4
  have hPpos : (0 : ℝ) < P := by linarith
  have hd : (0 : ℝ) < 4 * P + 1 := by linarith
  rcases hq with rfl | rfl | rfl
  · have ht4 : 4 ≤ |t| := by
      rcases htc with h | h
      · exact absurd ⟨rfl, h⟩ hnot
      · exact h
    have hc : ∀ j ∈ range 7, e3_term P T y (j + 1) ≤
        (if j = 1 then 0.92 * (6.5 / (16 * (1 : ℝ) ^ 2)) else if j = 3 then 0.51 * (6.5 / (16 * (2 : ℝ) ^ 2))
          else if j = 5 then 0.11 * (6.5 / (16 * (3 : ℝ) ^ 2)) else 1 / 10 ^ 9) := by
      intro j hj
      rw [Finset.mem_range] at hj
      interval_cases j
      · exact (e3_T_tiny hP4 hT (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) hco ht12
          hrel).trans (by norm_num)
      · refine (e3_T_mult (l := 1) hP4 h4T (by norm_num) (by norm_num) (by norm_num) ht4 (by push_cast; linarith)
          hrel (w := 0.92) (e3_W2 ?_ ?_)).trans (by norm_num)
        · rw [le_div_iff₀ hd]; push_cast; linarith
        · rw [div_le_iff₀ hd]; push_cast; linarith
      · exact (e3_T_tiny hP4 hT (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) hco ht12
          hrel).trans (by norm_num)
      · refine (e3_T_mult (l := 2) hP4 h4T (by norm_num) (by norm_num) (by norm_num) ht4 (by push_cast; linarith)
          hrel (w := 0.51) (e3_W4 ?_ ?_)).trans (by norm_num)
        · rw [le_div_iff₀ hd]; push_cast; linarith
        · rw [div_le_iff₀ hd]; push_cast; linarith
      · exact (e3_T_tiny hP4 hT (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) hco ht12
          hrel).trans (by norm_num)
      · refine (e3_T_mult (l := 3) hP4 h4T (by norm_num) (by norm_num) (by norm_num) ht4 (by push_cast; linarith)
          hrel (w := 0.11) (e3_W6 ?_ ?_)).trans (by norm_num)
        · rw [le_div_iff₀ hd]; push_cast; linarith
        · rw [div_le_iff₀ hd]; push_cast; linarith
      · exact (e3_T_tiny hP4 hT (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) hco ht12
          hrel).trans (by norm_num)
    refine (Finset.sum_le_sum hc).trans ?_
    simp only [Finset.sum_range_succ, Finset.sum_range_zero]
    norm_num
  · have hc : ∀ j ∈ range 7, e3_term P T y (j + 1) ≤ (if j = 3 then 0.51 * 0.84 else 1 / 10 ^ 9) := by
      intro j hj
      rw [Finset.mem_range] at hj
      interval_cases j
      · exact (e3_T_tiny hP4 hT (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) hco ht12
          hrel).trans (by norm_num)
      · exact (e3_T_tiny hP4 hT (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) hco ht12
          hrel).trans (by norm_num)
      · exact (e3_T_tiny hP4 hT (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) hco ht12
          hrel).trans (by norm_num)
      · have hW : 2 * Fmin ((((3 + 1 : ℕ)) : ℝ) * P / (4 * P + 1)) ≤ 0.51 := by
          apply e3_W4
          · rw [le_div_iff₀ hd]; push_cast; linarith
          · rw [div_le_iff₀ hd]; push_cast; linarith
        rcases htc with h2 | h4
        · exact (e3_T_two hP4 h4T hT251 (by norm_num) (by norm_num) h2 hrel hW).trans (by norm_num)
        · exact (e3_T_mult (l := 1) hP4 h4T (by norm_num) (by norm_num) (by norm_num) h4 (by push_cast; linarith)
            hrel hW).trans (by norm_num)
      · exact (e3_T_tiny hP4 hT (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) hco ht12
          hrel).trans (by norm_num)
      · exact (e3_T_tiny hP4 hT (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) hco ht12
          hrel).trans (by norm_num)
      · exact (e3_T_tiny hP4 hT (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) hco ht12
          hrel).trans (by norm_num)
    refine (Finset.sum_le_sum hc).trans ?_
    simp only [Finset.sum_range_succ, Finset.sum_range_zero]
    norm_num
  · have hc : ∀ j ∈ range 7, e3_term P T y (j + 1) ≤ (if j = 5 then 0.11 * 0.84 else 1 / 10 ^ 9) := by
      intro j hj
      rw [Finset.mem_range] at hj
      interval_cases j
      · exact (e3_T_tiny hP4 hT (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) hco ht12
          hrel).trans (by norm_num)
      · exact (e3_T_tiny hP4 hT (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) hco ht12
          hrel).trans (by norm_num)
      · exact (e3_T_tiny hP4 hT (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) hco ht12
          hrel).trans (by norm_num)
      · exact (e3_T_tiny hP4 hT (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) hco ht12
          hrel).trans (by norm_num)
      · exact (e3_T_tiny hP4 hT (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) hco ht12
          hrel).trans (by norm_num)
      · have hW : 2 * Fmin ((((5 + 1 : ℕ)) : ℝ) * P / (4 * P + 1)) ≤ 0.11 := by
          apply e3_W6
          · rw [le_div_iff₀ hd]; push_cast; linarith
          · rw [div_le_iff₀ hd]; push_cast; linarith
        rcases htc with h2 | h4
        · exact (e3_T_two hP4 h4T hT251 (by norm_num) (by norm_num) h2 hrel hW).trans (by norm_num)
        · exact (e3_T_mult (l := 1) hP4 h4T (by norm_num) (by norm_num) (by norm_num) h4 (by push_cast; linarith)
            hrel hW).trans (by norm_num)
      · exact (e3_T_tiny hP4 hT (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) hco ht12
          hrel).trans (by norm_num)
    refine (Finset.sum_le_sum hc).trans ?_
    simp only [Finset.sum_range_succ, Finset.sum_range_zero]
    norm_num

/-! ## The certificate against the classes `q ∈ {2, 4, 6}`, `(q, |t|) ≠ (2, 2)` -/

theorem e3_core (hX1 : e3_X1) {P x T q : ℕ} {a t : ℤ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x)
    (hxm : x < 4 * P) (hev : Even x) (hTdef : T = (Eeven P - 5) / 2) {ε A lo hi k₀ : ℤ}
    (hε : ε = 1 ∨ ε = -1) (hW : Window (4 * P) x (Eeven P) ε A lo hi)
    (hlo : lo ≤ k₀ - T + 1) (hhi : k₀ + T - 1 ≤ hi)
    (hq : q = 2 ∨ q = 4 ∨ q = 6) (hco : Int.gcd a q = 1) (ht12 : |t| ≤ 12) (htc : |t| = 2 ∨ 4 ≤ |t|)
    (hnot : ¬ (q = 2 ∧ |t| = 2)) (hrel : (q : ℤ) * ((x / 2 : ℕ) : ℤ) ^ 3 = 2 * P * a + t) : False := by
  have hE : Eeven P = (P + 1) / 2 + 140 := rfl
  have hT1 : 1 ≤ T := by omega
  have hT6 : 1000000 ≤ T := by omega
  have hTP : T < P := by omega
  have h4T : P < 4 * T := by omega
  have hT251 : 1000 * T ≤ 251 * P := by omega
  -- `P ∤ x` by the square period
  have hPx : ¬ P ∣ x := by
    intro hd
    have hg := hW.g_bound (by omega : 0 < 4 * P)
    have h1 : P ∣ gN (4 * P) x := by
      unfold gN
      exact Nat.dvd_gcd (dvd_mul_left P 4) (dvd_pow hd two_ne_zero)
    have h2 : 0 < gN (4 * P) x := by
      unfold gN
      exact Nat.gcd_pos_of_pos_left _ (by omega)
    have h3 := Nat.le_of_dvd h2 h1
    have h5 : 5 ≤ Eeven P - 4 := by omega
    have h6 : P * 5 ≤ gN (4 * P) x * (Eeven P - 4) := Nat.mul_le_mul h3 h5
    omega
  -- the median weights and the certificate
  have hA : A ≤ (A + T - 1) - T + 1 := by omega
  have hA' : (A + T - 1) + T - 1 ≤ A + (Eeven P : ℤ) - 5 := by omega
  obtain ⟨S, v, hSr, hv, hsum, hmed⟩ := median_mass (by omega : 2 ≤ 4 * P) hx1 hxm hε hW hT1 hA hA'
  have hcert := hX1 (by omega : 2 ≤ 4 * P) hW hT1 hlo hhi S
    (fun a ha => ⟨by have := (hSr a ha).1; omega, by have := (hSr a ha).2; omega⟩) v hv hsum.le
  rw [hsum] at hcert
  -- the even digit `x = 2y`
  obtain ⟨y, hy⟩ := hev
  have hx2 : x / 2 = y := by omega
  have hxy : x = 2 * y := by omega
  rw [hx2] at hrel
  have hevx : Even x := ⟨y, hy⟩
  set m : ℕ := 4 * P with hm
  set b : ℝ := (m : ℝ) + 1 with hb
  have hPr : (4000000 : ℝ) ≤ P := by exact_mod_cast hP4
  have hbP : b = 4 * (P : ℝ) + 1 := by rw [hb, hm]; push_cast; ring
  have hbpos : 0 < b := by rw [hbP]; linarith
  have hT0 : (0 : ℝ) < T := by exact_mod_cast (show 0 < T by omega)
  set u : ℝ := √(P : ℝ) with hu
  have hu0 : 0 ≤ u := Real.sqrt_nonneg _
  have hu2 : u ^ 2 = P := Real.sq_sqrt (by linarith)
  have hu4 : 2000 ≤ u := by nlinarith
  set f : ℤ → ℝ := fun h => Fmin ((h : ℝ) / b) * ‖Vsq m x ε S v h‖ with hf
  have hf0 : ∀ h, 0 ≤ f h := fun h => mul_nonneg (e3_Fmin_nonneg _) (norm_nonneg _)
  set g : ℤ → ℝ := fun h => Fmin ((h : ℝ) / b) * ‖Ucube m x T k₀ h‖ with hgdef
  have hg0 : ∀ h, 0 ≤ g h := fun h => mul_nonneg (e3_Fmin_nonneg _) (norm_nonneg _)
  have hgneg : ∀ h, g (-h) = g h := by
    intro h
    show Fmin (((-h : ℤ) : ℝ) / b) * ‖Ucube m x T k₀ (-h)‖ = Fmin ((h : ℝ) / b) * ‖Ucube m x T k₀ h‖
    rw [e3_U_neg, show ((-h : ℤ) : ℝ) / b = -((h : ℝ) / b) by push_cast; ring, e3_Fmin_neg]
  set Hs : Finset ℤ := (Finset.Ioo (-2 * (m : ℤ)) (2 * m)).filter (fun h => h ≠ 0) with hHs
  -- termwise bound
  have hterm : ∀ h ∈ Hs, Fmin ((h : ℝ) / b) * ‖Ucube m x T k₀ h‖ * ‖Vsq m x ε S v h‖ ≤
      (u / T) * f h + (if (P : ℤ) ∣ h then g h else 0) := by
    intro h hh
    rw [hHs, Finset.mem_filter, Finset.mem_Ioo] at hh
    obtain ⟨⟨hh1, hh2⟩, hh0⟩ := hh
    have hF0 := e3_Fmin_nonneg ((h : ℝ) / b)
    have hV0 := norm_nonneg (Vsq m x ε S v h)
    have hfh : f h = Fmin ((h : ℝ) / b) * ‖Vsq m x ε S v h‖ := rfl
    have hfu : 0 ≤ (u / T) * f h := mul_nonneg (div_nonneg hu0 hT0.le) (hf0 h)
    by_cases hPh : (P : ℤ) ∣ h
    · rw [if_pos hPh]
      have hV1 : ‖Vsq m x ε S v h‖ ≤ 1 := (e3_V_le m x ε S v hv h).trans (le_of_eq hsum)
      have hgh : g h = Fmin ((h : ℝ) / b) * ‖Ucube m x T k₀ h‖ := rfl
      have := mul_le_mul_of_nonneg_left hV1 (mul_nonneg hF0 (norm_nonneg (Ucube m x T k₀ h)))
      linarith
    · rw [if_neg hPh, add_zero]
      set k := h.natAbs with hk
      have hke := Int.natAbs_eq h
      rw [← hk] at hke
      have hUk : ‖Ucube m x T k₀ h‖ = ‖Ucube m x T k₀ k‖ := by
        rcases hke with e | e
        · rw [← e]
        · rw [e, e3_U_neg]
      have hk1 : 1 ≤ k := by rcases hke with e | e <;> omega
      have hk2 : k ≤ 2 * (4 * P) - 1 := by rcases hke with e | e <;> omega
      have hdvd : (P : ℤ) ∣ h ↔ P ∣ k := by
        rw [hk]
        first | exact Int.natCast_dvd | exact Int.ofNat_dvd_left
      have hU : ‖Ucube m x T k₀ h‖ ≤ u / T := by
        rw [hUk]
        exact e3_nondiv hP hx1 hevx hPx hT1 hTP k₀ hk1 hk2 (fun hd => hPh (hdvd.mpr hd))
      rw [hfh]
      have h1 := mul_le_mul_of_nonneg_left hU hF0
      have h2 := mul_le_mul_of_nonneg_right h1 hV0
      linarith [show Fmin ((h : ℝ) / b) * (u / T) * ‖Vsq m x ε S v h‖ =
        u / T * (Fmin ((h : ℝ) / b) * ‖Vsq m x ε S v h‖) by ring]
  -- summability of `f` (finite support) and the median mass
  have hfs : Summable f := by
    apply summable_of_ne_finset_zero (s := Finset.Icc (-(3 * (m : ℤ))) (3 * m))
    intro h hns
    rw [Finset.mem_Icc] at hns
    have hh : (3 * (m : ℤ) + 1) ≤ |h| := by
      rw [le_abs]
      by_contra hc
      push Not at hc
      omega
    have hh' : (3 * (m : ℝ) + 1) ≤ |(h : ℝ)| := by
      rw [← Int.cast_abs]
      exact_mod_cast hh
    have : 2 < |(h : ℝ) / b| := by
      rw [abs_div, abs_of_pos hbpos, lt_div_iff₀ hbpos, hb]
      have : (0 : ℝ) ≤ m := by positivity
      linarith
    simp only [hf, e3_Fmin_zero this, zero_mul]
  have hsumf : ∑ h ∈ Hs, f h ≤ 2 * b / T := by
    have h1 : ∑ h ∈ Hs, f h ≤ ∑' h, f h := by
      first
        | exact hfs.sum_le_tsum Hs (fun h _ => hf0 h)
        | exact sum_le_tsum Hs (fun h _ => hf0 h) hfs
    exact h1.trans hmed
  -- the multiples of `P`: `h = ±P(j + 1)`, `j < 7`
  set img1 : Finset ℤ := (range 7).image (fun j : ℕ => (P : ℤ) * ((j : ℤ) + 1)) with himg1
  set img2 : Finset ℤ := (range 7).image (fun j : ℕ => -((P : ℤ) * ((j : ℤ) + 1))) with himg2
  have hPpos : (0 : ℤ) < P := by exact_mod_cast hP.pos
  have hsub : Hs.filter (fun h => (P : ℤ) ∣ h) ⊆ img1 ∪ img2 := by
    intro h hh
    rw [Finset.mem_filter, hHs, Finset.mem_filter, Finset.mem_Ioo] at hh
    obtain ⟨⟨⟨hh1, hh2⟩, hh0⟩, ⟨c, hc⟩⟩ := hh
    have hcl : -7 ≤ c := by
      by_contra hcon
      push Not at hcon
      have : (P : ℤ) * c ≤ (P : ℤ) * (-8) := mul_le_mul_of_nonneg_left (by omega) hPpos.le
      rw [hm] at hh1
      push_cast at hh1
      omega
    have hcu : c ≤ 7 := by
      by_contra hcon
      push Not at hcon
      have : (P : ℤ) * 8 ≤ (P : ℤ) * c := mul_le_mul_of_nonneg_left (by omega) hPpos.le
      rw [hm] at hh2
      push_cast at hh2
      omega
    have hc0 : c ≠ 0 := by
      rintro rfl
      rw [mul_zero] at hc
      exact hh0 hc
    rw [Finset.mem_union, himg1, himg2, Finset.mem_image, Finset.mem_image]
    rcases lt_or_gt_of_ne hc0 with hneg | hpos
    · right
      refine ⟨(-c - 1).toNat, Finset.mem_range.mpr (by omega), ?_⟩
      rw [Int.toNat_of_nonneg (by omega), hc]
      ring
    · left
      refine ⟨(c - 1).toNat, Finset.mem_range.mpr (by omega), ?_⟩
      rw [Int.toNat_of_nonneg (by omega), hc]
      ring
  have hinj1 : Set.InjOn (fun j : ℕ => (P : ℤ) * ((j : ℤ) + 1)) ↑(range 7) := by
    intro j _ j' _ he
    have := mul_left_cancel₀ (ne_of_gt hPpos) he
    omega
  have hinj2 : Set.InjOn (fun j : ℕ => -((P : ℤ) * ((j : ℤ) + 1))) ↑(range 7) := by
    intro j _ j' _ he
    have he' : (P : ℤ) * ((j : ℤ) + 1) = (P : ℤ) * ((j' : ℤ) + 1) := by
      simp only at he
      linarith
    have := mul_left_cancel₀ (ne_of_gt hPpos) he'
    omega
  have hgj : ∀ j ∈ range 7, g ((P : ℤ) * ((j : ℤ) + 1)) = e3_term P T y (j + 1) / 2 := by
    intro j hj
    have hj7 : j + 1 ≤ 7 := by rw [Finset.mem_range] at hj; omega
    have hdiv := e3_div (T := T) hP hx1 hevx hT1 k₀ (j := j + 1) (by omega) hj7
    have hh : (P : ℤ) * ((j : ℤ) + 1) = (((j + 1) * P : ℕ) : ℤ) := by push_cast; ring
    simp only [hgdef]
    rw [hh, hdiv]
    unfold e3_term
    have hF : Fmin (((((j + 1) * P : ℕ) : ℤ) : ℝ) / b) = Fmin (((j + 1 : ℕ) : ℝ) * P / (4 * P + 1)) := by
      congr 1
      rw [hbP]
      push_cast
      ring
    have hD : DT T (((((j + 1) * P : ℕ)) : ℝ) * (x : ℝ) ^ 3 / ((4 * P : ℕ) : ℝ) ^ 2) =
        DT T (((j + 1 : ℕ) : ℝ) * (y : ℝ) ^ 3 / (2 * P)) := by
      congr 1
      rw [hxy]
      have : (P : ℝ) ≠ 0 := by positivity
      push_cast
      field_simp
      ring
    rw [hF, hD]
    ring
  have hmult : ∑ h ∈ Hs.filter (fun h => (P : ℤ) ∣ h), g h ≤ ∑ j ∈ range 7, e3_term P T y (j + 1) := by
    have h1 : ∑ h ∈ Hs.filter (fun h => (P : ℤ) ∣ h), g h ≤ ∑ h ∈ img1 ∪ img2, g h :=
      Finset.sum_le_sum_of_subset_of_nonneg hsub (fun h _ _ => hg0 h)
    have h2 := Finset.sum_union_inter (s₁ := img1) (s₂ := img2) (f := g)
    have h3 : 0 ≤ ∑ h ∈ img1 ∩ img2, g h := Finset.sum_nonneg (fun h _ => hg0 h)
    have h4 : ∑ h ∈ img1, g h = ∑ j ∈ range 7, e3_term P T y (j + 1) / 2 := by
      rw [himg1, Finset.sum_image hinj1]
      exact Finset.sum_congr rfl hgj
    have h5 : ∑ h ∈ img2, g h = ∑ j ∈ range 7, e3_term P T y (j + 1) / 2 := by
      rw [himg2, Finset.sum_image hinj2]
      refine Finset.sum_congr rfl (fun j hj => ?_)
      rw [hgneg]
      exact hgj j hj
    have h6 : ∑ j ∈ range 7, e3_term P T y (j + 1) / 2 = (∑ j ∈ range 7, e3_term P T y (j + 1)) / 2 := by
      rw [Finset.sum_div]
    linarith
  -- the numbers
  have hnum := e3_numeric hP4 hT6 h4T.le hT251 hq hco ht12 htc hnot hrel
  have hS1 : ∑ h ∈ Hs, Fmin ((h : ℝ) / b) * ‖Ucube m x T k₀ h‖ * ‖Vsq m x ε S v h‖ ≤
      (u / T) * (2 * b / T) + 0.431 := by
    refine (Finset.sum_le_sum hterm).trans ?_
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.sum_filter]
    have h1 := mul_le_mul_of_nonneg_left hsumf (div_nonneg hu0 hT0.le)
    linarith
  have h4TR : (P : ℝ) < 4 * T := by exact_mod_cast h4T
  have hT2 : u ^ 4 < 16 * (T : ℝ) ^ 2 := by
    have h1 : u ^ 2 < 4 * T := by rw [hu2]; exact h4TR
    have h2 : (u ^ 2) ^ 2 < (4 * (T : ℝ)) ^ 2 := pow_lt_pow_left₀ h1 (by positivity) (by norm_num)
    have e1 : (u ^ 2) ^ 2 = u ^ 4 := by ring
    have e2 : (4 * (T : ℝ)) ^ 2 = 16 * (T : ℝ) ^ 2 := by ring
    linarith
  have h1u : 2000 * u ^ 3 ≤ u ^ 4 := by
    have := mul_le_mul_of_nonneg_right hu4 (show 0 ≤ u ^ 3 by positivity)
    have e : u * u ^ 3 = u ^ 4 := by ring
    linarith
  have h2u : 4000000 * u ≤ u ^ 3 := by
    have h0 : (4000000 : ℝ) ≤ u ^ 2 := by rw [hu2]; exact hPr
    have := mul_le_mul_of_nonneg_left h0 hu0
    have e : u * u ^ 2 = u ^ 3 := by ring
    linarith
  have hmain : (u / T) * (2 * b / T) ≤ 0.0641 := by
    have key : u * (2 * b) ≤ 0.0641 * ((T : ℝ) * T) := by
      rw [hbP, ← hu2]
      have e1 : u * (2 * (4 * u ^ 2 + 1)) = 8 * u ^ 3 + 2 * u := by ring
      have e2 : (T : ℝ) * T = (T : ℝ) ^ 2 := by ring
      rw [e1, e2]
      linarith
    rw [div_mul_div_comm, div_le_iff₀ (by positivity)]
    exact key
  have hb3 : 8 / b ^ 3 ≤ 1 / 1000000 := by
    have h20 : (200 : ℝ) ≤ b := by rw [hbP]; linarith
    have : (200 : ℝ) ^ 3 ≤ b ^ 3 := pow_le_pow_left₀ (by norm_num) h20 3
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]
    linarith
  have hc' : (1 : ℝ) / 2 ≤ (u / T) * (2 * b / T) + 0.431 + 8 / b ^ 3 := by
    linarith
  linarith

/-! ## E3 -/

/-- E3 `even_evenq` against the frozen type of X1 (`cert1`) -/
theorem even_evenq_of (hX1 : e3_X1) {P x q : ℕ} {a t : ℤ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x)
    (hxm : x < 4 * P) (hev : Even x) (hend : JGe (4 * P + 1) x (Eeven P) ∨ KGe (4 * P + 1) x (Eeven P))
    (hq1 : 1 ≤ q) (hq7 : q ≤ 7) (hqe : Even q) (ht0 : t ≠ 0) (ht : |t| ≤ 12) (hco : Int.gcd a q = 1)
    (hrel : (q : ℤ) * ((x / 2 : ℕ) : ℤ) ^ 3 = 2 * P * a + t) :
    ∃ (ε a' : ℤ), (ε = 1 ∨ ε = -1) ∧ Odd a' ∧ ((x / 2 : ℕ) : ℤ) ^ 3 = P * a' + ε ∧ Even (x / 2) := by
  have hq : q = 2 ∨ q = 4 ∨ q = 6 := by
    obtain ⟨k, hk⟩ := hqe
    omega
  obtain ⟨Y, hYdef⟩ : ∃ Y : ℤ, Y = ((x / 2 : ℕ) : ℤ) := ⟨_, rfl⟩
  have hrelY : (q : ℤ) * Y ^ 3 = 2 * P * a + t := by rw [hYdef]; exact hrel
  have hht : (2 : ℤ) ∣ t := by
    rcases hq with rfl | rfl | rfl
    · exact ⟨Y ^ 3 - P * a, by push_cast at hrelY; linear_combination -hrelY⟩
    · exact ⟨2 * Y ^ 3 - P * a, by push_cast at hrelY; linear_combination -hrelY⟩
    · exact ⟨3 * Y ^ 3 - P * a, by push_cast at hrelY; linear_combination -hrelY⟩
  have htc : |t| = 2 ∨ 4 ≤ |t| := by
    obtain ⟨s, hs⟩ := hht
    rcases abs_cases t with ⟨h, _⟩ | ⟨h, _⟩ <;> omega
  by_cases hfin : q = 2 ∧ |t| = 2
  · obtain ⟨rfl, h2⟩ := hfin
    obtain ⟨ε, hε, hte⟩ : ∃ ε : ℤ, (ε = 1 ∨ ε = -1) ∧ t = 2 * ε := by
      rcases (abs_eq (by norm_num : (0 : ℤ) ≤ 2)).mp h2 with h | h
      · exact ⟨1, Or.inl rfl, by rw [h]; norm_num⟩
      · exact ⟨-1, Or.inr rfl, by rw [h]; norm_num⟩
    have hco' : Int.gcd a 2 = 1 := by exact_mod_cast hco
    have hY : Y ^ 3 = P * a + ε := by
      push_cast at hrelY
      rw [hte] at hrelY
      linarith
    have ha : Odd a := by
      rcases Int.even_or_odd a with h | h
      · exfalso
        obtain ⟨k, hk⟩ := h
        obtain ⟨u, v, huv⟩ := Int.isCoprime_iff_gcd_eq_one.mpr hco'
        rw [hk] at huv
        have h2 : (2 : ℤ) ∣ 1 := ⟨u * k + v, by linear_combination -huv⟩
        norm_num at h2
      · exact h
    have hPo : Odd (P : ℤ) := by
      rcases hP.eq_two_or_odd' with h | h
      · omega
      · obtain ⟨k, hk⟩ := h
        exact ⟨k, by rw [hk]; push_cast; ring⟩
    have hεo : Odd ε := by
      rcases hε with h | h
      · exact ⟨0, by rw [h]; norm_num⟩
      · exact ⟨-1, by rw [h]; norm_num⟩
    have hev3 : Even (Y ^ 3) := by
      rw [hY]
      exact Odd.add_odd (hPo.mul ha) hεo
    have hevy : Even Y := by
      rcases Int.even_or_odd Y with h | h
      · exact h
      · exfalso
        have h3 : Odd (Y ^ 3) := h.pow
        exact (Int.not_even_iff_odd.mpr h3) hev3
    refine ⟨ε, a, hε, ha, by rw [← hYdef]; exact hY, ?_⟩
    obtain ⟨k, hk⟩ := hevy
    exact ⟨k.toNat, by omega⟩
  · exfalso
    have hE : Eeven P = (P + 1) / 2 + 140 := rfl
    obtain ⟨T, hTdef⟩ : ∃ T, T = (Eeven P - 5) / 2 := ⟨_, rfl⟩
    rcases hend with hJ | hK
    · have hW := Lumen.Address.low (by omega : 2 ≤ 4 * P) hx1 hxm hJ
      exact e3_core hX1 hP hP4 hx1 hxm hev hTdef (k₀ := -(T : ℤ)) (Or.inr rfl) hW (by omega) (by omega)
        hq hco ht htc hfin hrel
    · have hW := Lumen.Address.high (by omega : 2 ≤ 4 * P) hx1 hxm (by omega) hK
      exact e3_core hX1 hP hP4 hx1 hxm hev hTdef (k₀ := (T : ℤ) + 1) (Or.inl rfl) hW (by omega) (by omega)
        hq hco ht htc hfin hrel

/-- E3 `even_evenq` (F §2.2 with FB §1): even `q` leaves `q = 2`, `t = ±2`: `Y = Pa + ε`, `a` odd, `x/2` even -/
theorem even_evenq {P x q : ℕ} {a t : ℤ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 4 * P)
    (hev : Even x) (hend : JGe (4 * P + 1) x (Eeven P) ∨ KGe (4 * P + 1) x (Eeven P))
    (hq1 : 1 ≤ q) (hq7 : q ≤ 7) (hqe : Even q) (ht0 : t ≠ 0) (ht : |t| ≤ 12) (hco : Int.gcd a q = 1)
    (hrel : (q : ℤ) * ((x / 2 : ℕ) : ℤ) ^ 3 = 2 * P * a + t) :
    ∃ (ε a' : ℤ), (ε = 1 ∨ ε = -1) ∧ Odd a' ∧ ((x / 2 : ℕ) : ℤ) ^ 3 = P * a' + ε ∧ Even (x / 2) :=
  even_evenq_of (fun {_ _ _ _ _ _ _} hm hW {_} hT {_} hlo hhi S hS v hv hV1 =>
    cert1 hm hW hT hlo hhi S hS v hv hV1)
    hP hP4 hx1 hxm hev hend hq1 hq7 hqe ht0 ht hco hrel

end F12S.R10
