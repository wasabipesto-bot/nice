import F12.Forms

/-!
# Exponential sums (BLUEPRINT-F12 §3.2–3.3; written proofs XII5 Lemmas 7, 8(i), XII7 §3.1)

The complete quadratic sum modulo a prime is never formed: the Fejér-weighted incomplete sum is
bounded directly by Cauchy–Schwarz and orthogonality over one full period (departure D-3).
-/

namespace F12

open Finset WeylTop

/-- `e(k x) = e(x)^k` -/
theorem ee_nat_mul (k : ℕ) (x : ℝ) : ee ((k : ℝ) * x) = ee x ^ k := by
  unfold ee
  rw [← Complex.exp_nat_mul]
  congr 1
  push_cast
  ring

/-- `e(t) = 1` only at integers -/
theorem ee_eq_one_iff (t : ℝ) : ee t = 1 ↔ ∃ n : ℤ, t = n := by
  constructor
  · intro h
    unfold ee at h
    obtain ⟨n, hn⟩ := Complex.exp_eq_one_iff.mp h
    refine ⟨n, ?_⟩
    have hpi : (2 * Real.pi * Complex.I : ℂ) ≠ 0 := by
      simp [Real.pi_ne_zero, Complex.I_ne_zero]
    have : (t : ℂ) = n := by
      apply mul_left_cancel₀ hpi
      rw [hn]; ring
    exact_mod_cast this
  · rintro ⟨n, rfl⟩
    exact ee_intCast n

theorem ee_zero : ee 0 = 1 := by simpa using ee_intCast 0

/-- `|e(t) - 1| = 2 |sin πt|` -/
theorem norm_ee_sub_one (t : ℝ) : ‖ee t - 1‖ = 2 * |Real.sin (Real.pi * t)| := by
  rw [ee_eq, Complex.norm_exp_I_mul_ofReal_sub_one, Real.norm_eq_abs, abs_mul, abs_two,
    show 2 * Real.pi * t / 2 = Real.pi * t by ring]

/-- the Dirichlet kernel in modulus -/
theorem norm_sum_ee_range (T : ℕ) (z : ℝ) (hz : Real.sin (Real.pi * z) ≠ 0) :
    ‖∑ k ∈ range T, ee (k * z)‖ = |Real.sin (Real.pi * T * z)| / |Real.sin (Real.pi * z)| := by
  have h1 : ee z ≠ 1 := by
    intro h
    have := norm_ee_sub_one z
    rw [h, sub_self, norm_zero] at this
    have : |Real.sin (Real.pi * z)| = 0 := by linarith
    exact hz (abs_eq_zero.mp this)
  simp_rw [ee_nat_mul]
  rw [geom_sum_eq h1, norm_div, ← ee_nat_mul, norm_ee_sub_one, norm_ee_sub_one,
    show Real.pi * (T * z) = Real.pi * T * z by ring, mul_div_mul_left _ _ two_ne_zero]

/-- orthogonality over a full period -/
theorem sum_ee_full_period {m : ℕ} (hm : 0 < m) (n : ℤ) :
    ∑ k ∈ range m, ee ((n : ℝ) * k / m) = if (m : ℤ) ∣ n then (m : ℂ) else 0 := by
  have hm' : (m : ℝ) ≠ 0 := by positivity
  have hk : ∀ k : ℕ, ee ((n : ℝ) * k / m) = ee ((n : ℝ) / m) ^ k := by
    intro k; rw [← ee_nat_mul]; congr 1; ring
  simp_rw [hk]
  split_ifs with hd
  · obtain ⟨q, rfl⟩ := hd
    have : ee ((((m : ℤ) * q : ℤ) : ℝ) / m) = 1 := by
      rw [show ((((m : ℤ) * q : ℤ) : ℝ) / m) = ((q : ℤ) : ℝ) by push_cast; field_simp]
      exact ee_intCast q
    rw [this]; simp
  · have h1 : ee ((n : ℝ) / m) ≠ 1 := by
      rw [Ne, ee_eq_one_iff]
      rintro ⟨q, hq⟩
      apply hd
      refine ⟨q, ?_⟩
      have : (n : ℝ) = m * q := by rw [← hq]; field_simp
      exact_mod_cast this
    rw [geom_sum_eq h1, ← ee_nat_mul,
      show (m : ℝ) * ((n : ℝ) / m) = ((n : ℤ) : ℝ) by field_simp, ee_intCast]
    simp

/-- the difference of two values of the quadratic phase `g(u) = c u(u-1)/(2m) + βu + γ` at
`u₁ = k₀ + k' - k₁`, `u₂ = k₀ + k' - k₂`: linear in `k'` with slope `c (k₂ - k₁) / m` -/
theorem quad_diff {m : ℕ} (hm : (m : ℝ) ≠ 0) (c : ℤ) (β γ : ℝ) (k₀ : ℤ) (k' k₁ k₂ : ℕ) :
    ((c : ℝ) * (((k₀ + k' - k₁ : ℤ) : ℝ) * (((k₀ + k' - k₁ : ℤ) : ℝ) - 1) / 2) / m
          + β * ((k₀ + k' - k₁ : ℤ) : ℝ) + γ)
      - ((c : ℝ) * (((k₀ + k' - k₂ : ℤ) : ℝ) * (((k₀ + k' - k₂ : ℤ) : ℝ) - 1) / 2) / m
          + β * ((k₀ + k' - k₂ : ℤ) : ℝ) + γ)
      = ((c * ((k₂ : ℤ) - k₁) : ℤ) : ℝ) * k' / m
        + ((c : ℝ) * ((k₂ : ℝ) - k₁) * (2 * k₀ - k₁ - k₂ - 1) / (2 * m) + β * ((k₂ : ℝ) - k₁)) := by
  push_cast
  field_simp
  ring

/-- **Gauss bound for the Fejér-weighted quadratic sum** (XII5 Lemma 8(i), in the form of
XII7 Theorem 1, Remark (b)): if `m ∤ c d` for `0 < |d| < T`, the double sum over
`u = k₀ + k' - k''` of `e(c u(u-1)/(2m) + βu + γ)` is at most `T √m` in modulus.  No primality:
for `m = G M`, `M` prime, `M ∤ c`, `T ≤ M` the hypothesis holds. -/
theorem gauss_fejer {m T : ℕ} (hm : 0 < m) (hT : T ≤ m) {c : ℤ}
    (hc : ∀ d : ℤ, 0 < |d| → |d| < T → ¬ (m : ℤ) ∣ c * d) (β γ : ℝ) (k₀ : ℤ) :
    ‖∑ k' ∈ range T, ∑ k'' ∈ range T,
        ee ((c : ℝ) * (((k₀ + k' - k'' : ℤ) : ℝ) * (((k₀ + k' - k'' : ℤ) : ℝ) - 1) / 2) / m
          + β * ((k₀ + k' - k'' : ℤ) : ℝ) + γ)‖ ≤ T * Real.sqrt m := by
  classical
  have hm' : (m : ℝ) ≠ 0 := by positivity
  set g : ℤ → ℝ := fun u => (c : ℝ) * ((u : ℝ) * ((u : ℝ) - 1) / 2) / m + β * (u : ℝ) + γ
    with hg
  set R : ℕ → ℂ := fun k' => ∑ k'' ∈ range T, ee (g (k₀ + k' - k'')) with hR
  show ‖∑ k' ∈ range T, R k'‖ ≤ T * Real.sqrt m
  -- orthogonality over a full period of `k'`
  have horth : ∀ k₁ ∈ range T, ∀ k₂ ∈ range T,
      ∑ k' ∈ range m, ee (g (k₀ + k' - k₁) - g (k₀ + k' - k₂))
        = if k₁ = k₂ then (m : ℂ) else 0 := by
    intro k₁ hk₁ k₂ hk₂
    rw [mem_range] at hk₁ hk₂
    split_ifs with hkk
    · subst hkk; simp [ee_zero]
    · have hd : ∀ k' : ℕ, g (k₀ + k' - k₁) - g (k₀ + k' - k₂)
          = ((c * ((k₂ : ℤ) - k₁) : ℤ) : ℝ) * k' / m
            + ((c : ℝ) * ((k₂ : ℝ) - k₁) * (2 * k₀ - k₁ - k₂ - 1) / (2 * m)
              + β * ((k₂ : ℝ) - k₁)) :=
        fun k' => quad_diff hm' c β γ k₀ k' k₁ k₂
      have hnd : ¬ (m : ℤ) ∣ c * ((k₂ : ℤ) - k₁) := by
        apply hc
        · exact abs_pos.mpr (sub_ne_zero.mpr (by omega))
        · exact abs_sub_lt_iff.mpr ⟨by omega, by omega⟩
      simp_rw [hd, ee_add]
      rw [← Finset.sum_mul, sum_ee_full_period hm]
      simp [hnd]
  -- the square of one inner sum
  have hR2 : ∀ k' : ℕ, ((‖R k'‖ ^ 2 : ℝ) : ℂ)
      = ∑ k₁ ∈ range T, ∑ k₂ ∈ range T, ee (g (k₀ + k' - k₁) - g (k₀ + k' - k₂)) := by
    intro k'
    rw [← Complex.normSq_eq_norm_sq, ← Complex.mul_conj]
    simp only [hR, map_sum, Finset.sum_mul_sum, ee_mul_conj]
  have hsum : ∑ k' ∈ range m, ‖R k'‖ ^ 2 = T * m := by
    have : ((∑ k' ∈ range m, ‖R k'‖ ^ 2 : ℝ) : ℂ) = ((T * m : ℝ) : ℂ) := by
      rw [Complex.ofReal_sum, Finset.sum_congr rfl (fun k' _ => hR2 k'), Finset.sum_comm]
      rw [Finset.sum_congr rfl (fun k₁ _ => Finset.sum_comm)]
      calc ∑ k₁ ∈ range T, ∑ k₂ ∈ range T, ∑ k' ∈ range m,
              ee (g (k₀ + k' - k₁) - g (k₀ + k' - k₂))
          = ∑ k₁ ∈ range T, ∑ k₂ ∈ range T, (if k₁ = k₂ then (m : ℂ) else 0) :=
            sum_congr rfl fun k₁ h₁ => sum_congr rfl fun k₂ h₂ => horth k₁ h₁ k₂ h₂
        _ = ∑ k₁ ∈ range T, (m : ℂ) :=
            sum_congr rfl fun k₁ h₁ => by simp [Finset.sum_ite_eq, h₁]
        _ = ((T * m : ℝ) : ℂ) := by simp
    exact_mod_cast this
  have h1 : ‖∑ k' ∈ range T, R k'‖ ≤ ∑ k' ∈ range T, ‖R k'‖ := norm_sum_le _ _
  have h2 : (∑ k' ∈ range T, ‖R k'‖) ^ 2 ≤ T * ∑ k' ∈ range T, ‖R k'‖ ^ 2 := by
    have := sq_sum_le_card_mul_sum_sq (s := range T) (f := fun k' => ‖R k'‖)
    simpa using this
  have h3 : ∑ k' ∈ range T, ‖R k'‖ ^ 2 ≤ ∑ k' ∈ range m, ‖R k'‖ ^ 2 :=
    Finset.sum_le_sum_of_subset_of_nonneg (range_subset_range.mpr hT)
      (fun _ _ _ => by positivity)
  have hfin : ‖∑ k' ∈ range T, R k'‖ ^ 2 ≤ ((T : ℝ) * Real.sqrt m) ^ 2 := by
    rw [mul_pow, Real.sq_sqrt (by positivity)]
    calc ‖∑ k' ∈ range T, R k'‖ ^ 2 ≤ (∑ k' ∈ range T, ‖R k'‖) ^ 2 :=
          pow_le_pow_left₀ (norm_nonneg _) h1 2
      _ ≤ T * ∑ k' ∈ range T, ‖R k'‖ ^ 2 := h2
      _ ≤ T * (T * m) := by rw [← hsum]; gcongr
      _ = (T : ℝ) ^ 2 * m := by ring
  exact (sq_le_sq₀ (norm_nonneg _) (by positivity)).mp hfin

/-- non-resonant frequencies of the cube phase -/
theorem Us_gauss {b x T : ℕ} (hp : (b - 1).Prime) (hx : ¬ (b - 1) ∣ x) (hT : T ≤ b - 1) (k₀ : ℤ)
    {h : ℕ} (hh : ¬ (b - 1) ∣ h) :
    ‖∑ k' ∈ range T, ∑ k'' ∈ range T, ee ((h : ℝ) * phase (b - 1) x (k₀ + k' - k''))‖
      ≤ T * Real.sqrt ((b - 1 : ℕ) : ℝ) := by
  have hm : 0 < b - 1 := hp.pos
  have hpZ : Prime ((b - 1 : ℕ) : ℤ) := Nat.prime_iff_prime_int.mp hp
  have hc : ∀ d : ℤ, 0 < |d| → |d| < T → ¬ ((b - 1 : ℕ) : ℤ) ∣ ((h : ℤ) * (x : ℤ) ^ 3) * d := by
    intro d hd0 hdT hdiv
    rcases hpZ.dvd_or_dvd hdiv with h1 | h1
    · rcases hpZ.dvd_or_dvd h1 with h2 | h2
      · exact hh (Int.natCast_dvd_natCast.mp h2)
      · exact hx (Int.natCast_dvd_natCast.mp (hpZ.dvd_of_dvd_pow h2))
    · have hT' : ((T : ℕ) : ℤ) ≤ ((b - 1 : ℕ) : ℤ) := by exact_mod_cast hT
      have := Int.eq_zero_of_abs_lt_dvd h1 (lt_of_lt_of_le hdT hT')
      rw [this] at hd0; simp at hd0
  have key := gauss_fejer hm hT hc ((h : ℝ) * (x : ℝ) ^ 3 / ((b - 1 : ℕ) : ℝ) ^ 2)
    ((h : ℝ) * (x : ℝ) ^ 3 / ((b - 1 : ℕ) : ℝ) ^ 3) k₀
  refine (congrArg norm ?_).trans_le key
  refine sum_congr rfl fun k' _ => sum_congr rfl fun k'' _ => ?_
  congr 1
  rw [phase_eq _ _ hm]
  push_cast
  ring

/-- the resonant frequency `h = m`: the sum is a squared Dirichlet kernel at `x³/m` -/
theorem Us_res {b x T : ℕ} (hb : 2 ≤ b) (k₀ : ℤ) :
    ‖∑ k' ∈ range T, ∑ k'' ∈ range T, ee (((b - 1 : ℕ) : ℝ) * phase (b - 1) x (k₀ + k' - k''))‖
      = ‖∑ k ∈ range T, ee ((k : ℝ) * ((x : ℝ) ^ 3 / ((b - 1 : ℕ) : ℝ)))‖ ^ 2 := by
  set m : ℕ := b - 1 with hmdef
  have hm : (m : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  set z : ℝ := (x : ℝ) ^ 3 / m with hz
  have hpt : ∀ k' k'' : ℕ, ee ((m : ℝ) * phase m x (k₀ + k' - k''))
      = ee ((x : ℝ) ^ 3 / (m : ℝ) ^ 2 + (x : ℝ) ^ 3 * k₀ / m)
        * (ee ((k' : ℝ) * z) * (starRingEnd ℂ) (ee ((k'' : ℝ) * z))) := by
    intro k' k''
    rw [ee_mul_conj, ← ee_add]
    have : (m : ℝ) * phase m x (k₀ + k' - k'')
        = ((((x : ℤ) ^ 3 * ((k₀ + k' - k'') * (k₀ + k' - k'' - 1) / 2)) : ℤ) : ℝ)
          + ((x : ℝ) ^ 3 / (m : ℝ) ^ 2 + (x : ℝ) ^ 3 * k₀ / m + ((k' : ℝ) * z - (k'' : ℝ) * z)) := by
      unfold phase cubeNum
      generalize (k₀ + k' - k'') * (k₀ + k' - k'' - 1) / 2 = C
      simp only [hz]
      push_cast
      field_simp
      ring
    rw [this, ee_add, ee_intCast, one_mul]
  have hS : ∑ k' ∈ range T, ∑ k'' ∈ range T, ee ((m : ℝ) * phase m x (k₀ + k' - k''))
      = ee ((x : ℝ) ^ 3 / (m : ℝ) ^ 2 + (x : ℝ) ^ 3 * k₀ / m)
        * ((∑ k' ∈ range T, ee ((k' : ℝ) * z))
          * (starRingEnd ℂ) (∑ k'' ∈ range T, ee ((k'' : ℝ) * z))) := by
    rw [map_sum, Finset.sum_mul_sum, Finset.mul_sum]
    refine sum_congr rfl fun k' _ => ?_
    rw [Finset.mul_sum]
    exact sum_congr rfl fun k'' _ => hpt k' k''
  rw [hS, norm_mul, norm_ee, one_mul, norm_mul, Complex.norm_conj, sq]

/-- the trivial bound -/
theorem Us_le (m x T : ℕ) (k₀ : ℤ) (h : ℕ) :
    ‖∑ k' ∈ range T, ∑ k'' ∈ range T, ee ((h : ℝ) * phase m x (k₀ + k' - k''))‖ ≤ (T : ℝ) ^ 2 := by
  calc _ ≤ ∑ k' ∈ range T, ‖∑ k'' ∈ range T, ee ((h : ℝ) * phase m x (k₀ + k' - k''))‖ :=
        norm_sum_le _ _
    _ ≤ ∑ k' ∈ range T, ∑ k'' ∈ range T, ‖ee ((h : ℝ) * phase m x (k₀ + k' - k''))‖ :=
        sum_le_sum fun _ _ => norm_sum_le _ _
    _ = (T : ℝ) ^ 2 := by simp [norm_ee, sq]

end F12
