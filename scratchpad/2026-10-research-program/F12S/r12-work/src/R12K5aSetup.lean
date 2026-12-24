import R12K5aScal
import R12K5aLem

/-!
# Round 12, leg L20 (K5a), part 3 (`R12K5aSetup`): `count_setup` (ND §4.1 with the parities of §4.2)

`k5a_core` is ND §4.1 for abstract row data (`m = g·N₀`, `N₀ = l·P`, `d = g·c`, `l = c·λ`, `x² = g·y²`,
`x³ = g·c·Z`) and the five scalar inequalities of `k5a_scalars`; `count_setup` instantiates it for the three rows.
Helpers carry the prefix `k5a_`.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

lemma k5a_two_part {W : ℤ} (hW : Odd W) (e : ℕ) : ¬ (2 : ℤ) ^ (e + 1) ∣ W * 2 ^ e := by
  intro h
  rw [pow_succ, mul_comm ((2 : ℤ) ^ e) 2] at h
  have h2 : (2 : ℤ) ∣ W := (mul_dvd_mul_iff_right (pow_ne_zero e (by norm_num : (2 : ℤ) ≠ 0))).mp h
  exact (Int.not_even_iff_odd.mpr hW) (even_iff_two_dvd.mpr h2)

set_option maxHeartbeats 1000000 in
/-- ND §4.1 for abstract row data -/
theorem k5a_core {m x y q d g c lam l P N₀ H₀ S R E t' : ℕ} {H t Z : ℤ}
    (hm2 : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hE8 : 8 ≤ E)
    (hend : JGe (m + 1) x E ∨ KGe (m + 1) x E)
    (hg : 1 ≤ g) (hc : 1 ≤ c) (hP : 1 ≤ P) (hq : 1 ≤ q)
    (hd : d = g * c) (hgcd : Nat.gcd q (d / g) = c) (hl : l = c * lam) (hN : N₀ = l * P) (hmN : m = g * N₀)
    (hx2 : x ^ 2 = g * y ^ 2) (hx3 : (x : ℤ) ^ 3 = g * c * Z)
    (hrel : (q : ℤ) * Z = (m : ℤ) * H + t) (ht' : (t' : ℤ) = |t|)
    (hyN : ¬ (N₀ : ℤ) ∣ (y : ℤ) ^ 2)
    (hbez : ∃ u v : ℤ, c * H * u - q * v = c)
    (hinv : ∃ r : ℤ, (l : ℤ) ∣ r * (y : ℤ) ^ 2 - 1)
    (hZ : Odd Z) (hlamo : Odd (lam : ℤ))
    (hpar : Odd (q : ℤ) ∨ (4 ∣ (q : ℤ) ∧ Odd H ∧ ∃ e : ℕ, 2 ≤ e ∧ e ≤ 10 ∧
      (2 : ℤ) ^ e ∣ Z * lam * (q : ℤ) ^ 2 ∧ ¬ (2 : ℤ) ^ (e + 1) ∣ Z * lam * (q : ℤ) ^ 2))
    (hR1 : 1 ≤ R) (hqm : 100 * q ≤ 8 * m)
    (sa : max 0 ((((g * Nat.gcd q (d / g) : ℕ) : ℚ) / q - 8 / 100 * d * t' / q) / 2) + (d * t' : ℚ) / m <
      69 / 100)
    (sb : (d * t' * lam * H₀ : ℚ) / m ≤ 71 / 10000)
    (sc : (N₀ : ℚ) * (29 / 100) - 8 > 4 * l * R)
    (sd : (E : ℚ) - 7 - 2 * q * lam * H₀ ≥ 8 / 100 * m)
    (se : ((l * (2 * S + 2) : ℕ) : ℚ) ≤ (E : ℚ) - 3) :
    ∃ (ε A lo hi k₀ p₀ u₀ z₀ U V cq : ℤ),
      Window m x E ε A lo hi ∧
      (Odd U ∨ (Odd V ∧ ∃ e : ℕ, 2 ≤ e ∧ e ≤ 10 ∧ (2 : ℤ) ^ e ∣ U ∧ ¬ (2 : ℤ) ^ (e + 1) ∣ U)) ∧
      ∀ j h : ℤ, |j| < (H₀ : ℤ) → |h - ((S : ℤ) + 1)| < (S : ℤ) →
        (U * (j * (j - 1) / 2) + V * j + cq - (u₀ + h * (y : ℤ) ^ 2)) % ((P : ℕ) : ℤ) = 0 →
        0 < triP P R z₀ (u₀ + h * (y : ℤ) ^ 2) →
        lo ≤ k₀ + (q : ℤ) * (lam : ℤ) * j ∧ k₀ + (q : ℤ) * (lam : ℤ) * j ≤ hi ∧
        A ≤ p₀ + (l : ℤ) * h ∧ p₀ + (l : ℤ) * h ≤ A + (E : ℤ) - 5 ∧
        digit m (phase m x (k₀ + (q : ℤ) * (lam : ℤ) * j) / ((m : ℕ) : ℝ)) = square m x ε (p₀ + (l : ℤ) * h) := by
  -- the window of the end
  obtain ⟨ε, A, lo, hi, hw, hε, hhl⟩ : ∃ ε A lo hi : ℤ, Window m x E ε A lo hi ∧ (ε = 1 ∨ ε = -1) ∧
      (E : ℤ) - 7 ≤ hi - lo := by
    rcases hend with h | h
    · exact ⟨-1, 3, -(E : ℤ), -1, Lumen.Address.low hm2 hx1 hxm h, Or.inr rfl, by omega⟩
    · exact ⟨1, 1, 2, (E : ℤ) - 5, Lumen.Address.high hm2 hx1 hxm hE8 h, Or.inl rfl, by omega⟩
  -- casts and sizes
  have hlam : 1 ≤ lam := by have := Int.odd_iff.mp hlamo; omega
  have hl1 : 1 ≤ l := by rw [hl]; exact Nat.mul_pos hc hlam
  have hN1 : 1 ≤ N₀ := by rw [hN]; exact Nat.mul_pos hl1 hP
  have hmZ : (m : ℤ) = g * N₀ := by exact_mod_cast hmN
  have hNZ : (N₀ : ℤ) = l * P := by exact_mod_cast hN
  have hlZ : (l : ℤ) = c * lam := by exact_mod_cast hl
  have hdZ : (d : ℤ) = g * c := by exact_mod_cast hd
  have hm0 : (0 : ℤ) < m := by omega
  have hg0 : (0 : ℤ) < g := by omega
  have hc0 : (0 : ℤ) < c := by omega
  have hq0 : (0 : ℤ) < q := by omega
  have hl0 : (0 : ℤ) < l := by omega
  have hP0 : (0 : ℤ) < P := by omega
  have hN0 : (0 : ℤ) < N₀ := by omega
  have hlam0 : (0 : ℤ) < lam := by omega
  have hgN : (g : ℤ) * N₀ = m := hmZ.symm
  -- the square digits
  obtain ⟨c₀, ρ, σ, hρ0, hρg, hσ1, hσN, hsq⟩ := k5a_sq hmN hg hN1 hx2 hyN hε
  -- the interval of `k₀`
  obtain ⟨kL, hkL⟩ : ∃ kL : ℤ, kL = lo + q * lam * H₀ := ⟨_, rfl⟩
  obtain ⟨kU, hkU⟩ : ∃ kU : ℤ, kU = hi - q * lam * H₀ := ⟨_, rfl⟩
  have hkk : (8 / 100 : ℚ) * m ≤ (kU : ℚ) - kL := by
    have h1 : ((E : ℤ) : ℚ) - 7 ≤ ((hi - lo : ℤ) : ℚ) := by exact_mod_cast hhl
    push_cast at h1
    rw [hkL, hkU]; push_cast; linarith
  have hqk : (q : ℤ) ≤ kU - kL := by
    have h1 : ((q : ℤ) : ℚ) ≤ ((kU - kL : ℤ) : ℚ) := by
      have : (100 * q : ℚ) ≤ 8 * m := by exact_mod_cast hqm
      push_cast; linarith
    exact_mod_cast h1
  -- the choice of `k₀` and `C`
  obtain ⟨u, v, huv⟩ := hbez
  obtain ⟨k₀, C, hk0L, hk0U, hgrid⟩ := k5a_grid (M2 := (m : ℤ) ^ 2) (e := g * c) (q := q)
    (μ := m * g * c * t) (c₁ := q * (g * c * Z - m ^ 2 * (ρ + 1) + m * g * σ)) (a := g * c * H) (b := q * g)
    (by positivity) (by positivity) hq0 hqk (fun n => ⟨-u * n, fun K hK => by
      obtain ⟨r, hr⟩ := hK
      exact ⟨-v * n + c * H * r, by
        rw [show K = -u * n + q * r by linarith]
        linear_combination (-(g : ℤ) * n) * huv⟩⟩)
  obtain ⟨X, hX⟩ : ∃ X : ℤ, X = g * c * Z := ⟨_, rfl⟩
  obtain ⟨Δ₀, hΔ₀⟩ : ∃ Δ₀ : ℤ, Δ₀ = m * X * k₀ + X - m ^ 2 * g * C - m ^ 2 * (ρ + 1) + m * g * σ := ⟨_, rfl⟩
  have hqΔ : (q : ℤ) * Δ₀ = m ^ 2 * (g * c * H * k₀ - q * g * C) + m * g * c * t * k₀ +
      q * (g * c * Z - m ^ 2 * (ρ + 1) + m * g * σ) := by
    rw [hΔ₀, hX]; linear_combination (m * g * c * k₀ : ℤ) * hrel
  rw [← hqΔ] at hgrid
  have habsμ : |(m : ℤ) * g * c * t| = m * g * c * t' := by
    rw [abs_mul, ← ht', abs_of_nonneg (show (0 : ℤ) ≤ m * g * c by positivity)]
  rw [habsμ, abs_mul, abs_of_pos hq0] at hgrid
  -- `|Δ₀| < .69 m²` (K5a (a), (d))
  have hΔ₀b : (|Δ₀| : ℚ) < 69 / 100 * (m : ℚ) ^ 2 := by
    have hq' : (0 : ℚ) < q := by exact_mod_cast hq0
    have hm' : (0 : ℚ) < m := by exact_mod_cast hm0
    have hgr : (2 : ℚ) * q * |(Δ₀ : ℚ)| ≤ max 0 ((m : ℚ) ^ 2 * (g * c) - m * g * c * t' * ((kU : ℚ) - kL)) +
        2 * (m * g * c * t' * q) := by
      have := (Int.cast_le (R := ℚ)).mpr hgrid
      push_cast at this
      linarith [this]
    rw [hgcd] at sa
    rw [hd] at sa
    push_cast at sa
    generalize hY : ((g : ℚ) * c / q - 8 / 100 * (g * c) * t' / q) / 2 = Y at sa
    have hY2 : 2 * q * (m : ℚ) ^ 2 * Y = (m : ℚ) ^ 2 * (g * c) - 8 / 100 * (m : ℚ) ^ 2 * (g * c) * t' := by
      rw [← hY]; field_simp; ring
    have hmono : (m : ℚ) * g * c * t' * (8 / 100 * m) ≤ m * g * c * t' * ((kU : ℚ) - kL) :=
      mul_le_mul_of_nonneg_left hkk (by positivity)
    have hmax : max 0 ((m : ℚ) ^ 2 * (g * c) - m * g * c * t' * ((kU : ℚ) - kL)) ≤
        2 * q * (m : ℚ) ^ 2 * max 0 Y := by
      rw [mul_max_of_nonneg _ _ (by positivity), mul_zero]
      exact max_le_max le_rfl (by nlinarith)
    have hsa : 2 * q * (m : ℚ) ^ 2 * (max 0 Y + g * c * t' / m) < 2 * q * (m : ℚ) ^ 2 * (69 / 100) :=
      mul_lt_mul_of_pos_left (by linarith [sa]) (by positivity)
    have he : 2 * q * (m : ℚ) ^ 2 * (g * c * t' / m) = 2 * (m * g * c * t' * q) := by
      field_simp
    have h3 : (2 : ℚ) * q * |(Δ₀ : ℚ)| < 2 * q * (69 / 100 * (m : ℚ) ^ 2) := by linarith
    exact lt_of_mul_lt_mul_left h3 (by positivity)
  -- the drift over `|j| < H₀` (K5a (b))
  obtain ⟨D₁, hD₁⟩ : ∃ D₁ : ℤ, D₁ = m * g * c * t' * lam * H₀ := ⟨_, rfl⟩
  have hD₁b : (D₁ : ℚ) ≤ 71 / 10000 * (m : ℚ) ^ 2 := by
    rw [hd] at sb
    push_cast at sb ⊢
    have hm' : (0 : ℚ) < m := by exact_mod_cast hm0
    rw [div_le_iff₀ hm'] at sb
    rw [hD₁]; push_cast; nlinarith [mul_le_mul_of_nonneg_left sb hm'.le]
  have hD₁0 : 0 ≤ D₁ := by rw [hD₁]; positivity
  -- the arc (7)
  obtain ⟨T, hT⟩ : ∃ T : ℤ, T = (m : ℤ) ^ 2 * g := ⟨_, rfl⟩
  have hT0 : 0 < T := by rw [hT]; positivity
  have hTN : T * N₀ = (m : ℤ) ^ 3 := by rw [hT, ← hgN]; ring
  obtain ⟨a₁, ha₁⟩ : ∃ a₁ : ℤ, a₁ = ((m + 1) * max 0 (D₁ - Δ₀)) / T + 1 := ⟨_, rfl⟩
  obtain ⟨a₂, ha₂⟩ : ∃ a₂ : ℤ, a₂ = ((m + 1) * max 0 (Δ₀ + D₁)) / T + 1 := ⟨_, rfl⟩
  have ha₁1 : 1 ≤ a₁ := by
    rw [ha₁]; have := Int.ediv_nonneg (mul_nonneg (by omega : (0 : ℤ) ≤ m + 1) (le_max_left 0 (D₁ - Δ₀))) hT0.le
    omega
  have ha₂1 : 1 ≤ a₂ := by
    rw [ha₂]; have := Int.ediv_nonneg (mul_nonneg (by omega : (0 : ℤ) ≤ m + 1) (le_max_left 0 (Δ₀ + D₁))) hT0.le
    omega
  have hroom : σ + a₁ + 2 * l * R ≤ σ + N₀ - 1 - a₂ := by
    have e1 := Int.ediv_mul_le ((m + 1) * max 0 (D₁ - Δ₀)) hT0.ne'
    have e2 := Int.ediv_mul_le ((m + 1) * max 0 (Δ₀ + D₁)) hT0.ne'
    have hsum : max 0 (D₁ - Δ₀) + max 0 (Δ₀ + D₁) ≤ 2 * D₁ + |Δ₀| := by
      rcases le_total 0 Δ₀ with h | h
      · rw [abs_of_nonneg h]
        have : max 0 (D₁ - Δ₀) ≤ D₁ := max_le hD₁0 (by linarith)
        have : max 0 (Δ₀ + D₁) ≤ Δ₀ + D₁ := max_le (by linarith) le_rfl
        linarith
      · rw [abs_of_nonpos h]
        have : max 0 (D₁ - Δ₀) ≤ D₁ - Δ₀ := max_le (by linarith) le_rfl
        have : max 0 (Δ₀ + D₁) ≤ D₁ := max_le hD₁0 (by linarith)
        linarith
    have hmul : (m + 1) * (max 0 (D₁ - Δ₀) + max 0 (Δ₀ + D₁)) ≤ (m + 1) * (2 * D₁ + |Δ₀|) :=
      mul_le_mul_of_nonneg_left hsum (by omega)
    -- in ℚ
    have hq1 : ((a₁ : ℚ) - 1) * T + ((a₂ : ℚ) - 1) * T ≤ ((m : ℚ) + 1) * (2 * D₁ + |(Δ₀ : ℚ)|) := by
      have h1 : (a₁ - 1) * T + (a₂ - 1) * T ≤ (m + 1) * (2 * D₁ + |Δ₀|) := by
        rw [ha₁, ha₂]; simp only [add_sub_cancel_right]; linarith
      have := (Int.cast_le (R := ℚ)).mpr h1
      push_cast at this
      linarith
    have hm' : (0 : ℚ) < m := by exact_mod_cast hm0
    have hg' : (1 : ℚ) ≤ g := by exact_mod_cast hg
    have hTq : (T : ℚ) = (m : ℚ) ^ 2 * g := by rw [hT]; push_cast; ring
    have hmq : (m : ℚ) = g * N₀ := by exact_mod_cast hmN
    have hb1 : ((m : ℚ) + 1) * (2 * D₁ + |(Δ₀ : ℚ)|) < ((m : ℚ) + 1) * (7042 / 10000 * (m : ℚ) ^ 2) :=
      mul_lt_mul_of_pos_left (by linarith) (by linarith)
    have hb2 : (((a₁ : ℚ) - 1) + ((a₂ : ℚ) - 1)) * g * (m : ℚ) ^ 2 <
        (7042 / 10000 * ((m : ℚ) + 1)) * (m : ℚ) ^ 2 := by
      rw [hTq] at hq1; linarith
    have hb3 := lt_of_mul_lt_mul_right hb2 (by positivity)
    have hb4 : ((((a₁ : ℚ) - 1) + ((a₂ : ℚ) - 1)) - 7042 / 10000 * N₀ - 7042 / 10000) * g < 0 := by
      rw [hmq] at hb3; linarith
    have hb5 : (((a₁ : ℚ) - 1) + ((a₂ : ℚ) - 1)) - 7042 / 10000 * N₀ - 7042 / 10000 < 0 := by
      by_contra hc; push Not at hc
      have := mul_nonneg hc (by linarith : (0 : ℚ) ≤ g)
      linarith
    have hsc : (N₀ : ℚ) * (29 / 100) - 8 > 4 * l * R := sc
    have hlR : (0 : ℚ) ≤ l * R := by positivity
    have hN0q : (0 : ℚ) ≤ N₀ := by positivity
    have : ((a₁ + 2 * l * R : ℤ) : ℚ) ≤ ((N₀ - 1 - a₂ : ℤ) : ℚ) := by
      push_cast; linarith
    have := (Int.cast_le (R := ℚ)).mp this
    linarith
  -- the quadratic in `j`
  obtain ⟨c', hc'⟩ : ∃ c' : ℤ, c' = c * Z * (k₀ * (k₀ - 1) / 2) + C := ⟨_, rfl⟩
  obtain ⟨ξ, hξ⟩ : ∃ ξ : ℤ, ξ = c' % l := ⟨_, rfl⟩
  obtain ⟨cq, hcq⟩ : ∃ cq : ℤ, cq = c' / l := ⟨_, rfl⟩
  have hξc := Int.emod_add_mul_ediv c' l
  rw [← hξ, ← hcq] at hξc
  obtain ⟨z₀, hz₀⟩ := k5a_centre (ξ := ξ) hl0 hroom
  have hev : (2 : ℤ) ∣ q * (q * lam - 1) := by
    rcases Int.even_or_odd (q : ℤ) with he | ho
    · exact dvd_mul_of_dvd_left (even_iff_two_dvd.mp he) _
    · exact dvd_mul_of_dvd_right (even_iff_two_dvd.mp ((ho.mul hlamo).sub_odd odd_one)) _
  obtain ⟨h2q, hh2q⟩ : ∃ h2q : ℤ, h2q = q * (q * lam - 1) / 2 := ⟨_, rfl⟩
  have hh2q2 : 2 * h2q = q * (q * lam - 1) := by rw [hh2q]; exact Int.mul_ediv_cancel' hev
  obtain ⟨U, hU⟩ : ∃ U : ℤ, U = Z * lam * q ^ 2 := ⟨_, rfl⟩
  obtain ⟨V, hV⟩ : ∃ V : ℤ, V = Z * k₀ * q + Z * h2q + H := ⟨_, rfl⟩
  have hQ : ∀ j : ℤ, c * Z * ((k₀ + q * lam * j) * (k₀ + q * lam * j - 1) / 2) + c * H * lam * j + C =
      ξ + l * (U * (j * (j - 1) / 2) + V * j + cq) := by
    intro j
    have h1 := k5a_B2_add k₀ (q * lam * j)
    have h2 := k5a_B2_mul (q * lam) j
    have h3 : (q * lam : ℤ) * (q * lam - 1) / 2 = lam * h2q := by
      have : 2 * ((q * lam : ℤ) * (q * lam - 1) / 2) = 2 * (lam * h2q) := by
        rw [Int.mul_ediv_cancel' (Int.even_mul_pred_self _).two_dvd]
        linear_combination (lam : ℤ) * hh2q2.symm
      exact mul_left_cancel₀ two_ne_zero this
    rw [h1, h2, h3, hU, hV]
    linear_combination -hc' - hξc - (Z * lam * q ^ 2 * (j * (j - 1) / 2) + (Z * k₀ * q + Z * h2q + H) * j) * hlZ
  have hpar' : Odd U ∨ (Odd V ∧ ∃ e : ℕ, 2 ≤ e ∧ e ≤ 10 ∧ (2 : ℤ) ^ e ∣ U ∧ ¬ (2 : ℤ) ^ (e + 1) ∣ U) := by
    rcases hpar with ho | ⟨h4, hH, he⟩
    · left; rw [hU]; exact (hZ.mul hlamo).mul (ho.pow)
    · right
      refine ⟨?_, by rw [hU]; exact he⟩
      obtain ⟨q₁, hq₁⟩ := h4
      have hh : h2q = 2 * (q₁ * (q * lam - 1)) := by
        have : 2 * h2q = 2 * (2 * (q₁ * (q * lam - 1))) := by rw [hh2q2, hq₁]; ring
        exact mul_left_cancel₀ two_ne_zero this
      have hV' : V = 2 * (Z * k₀ * 2 * q₁ + Z * (q₁ * (q * lam - 1))) + H := by
        rw [hV, hh]; linear_combination Z * k₀ * hq₁
      rw [hV']
      exact (even_two_mul _).add_odd hH
  -- the square positions
  obtain ⟨r, hr⟩ := hinv
  obtain ⟨pst, hpst⟩ : ∃ pst : ℤ, pst = r * (ξ - c₀) := ⟨_, rfl⟩
  obtain ⟨p₀, hp₀⟩ : ∃ p₀ : ℤ, p₀ = (A - l) + (pst - (A - l)) % l := ⟨_, rfl⟩
  have hp0a : A - l ≤ p₀ := by rw [hp₀]; have := Int.emod_nonneg (pst - (A - l)) hl0.ne'; linarith
  have hp0b : p₀ < A := by rw [hp₀]; have := Int.emod_lt_of_pos (pst - (A - l)) hl0; linarith
  have hp0d : (l : ℤ) ∣ c₀ + p₀ * (y : ℤ) ^ 2 - ξ := by
    have h1 : (l : ℤ) ∣ p₀ - pst := by
      have := Int.emod_add_mul_ediv (pst - (A - l)) l
      exact ⟨-((pst - (A - l)) / l), by rw [hp₀]; linarith⟩
    obtain ⟨a1, ha1⟩ := h1
    obtain ⟨a2, ha2⟩ := hr
    exact ⟨a1 * (y : ℤ) ^ 2 + (ξ - c₀) * a2, by
      rw [show p₀ = pst + l * a1 by linarith, hpst]
      linear_combination (ξ - c₀) * ha2⟩
  obtain ⟨u₀, hu₀⟩ : ∃ u₀ : ℤ, u₀ = (c₀ + p₀ * (y : ℤ) ^ 2 - ξ) / l := ⟨_, rfl⟩
  have hu₀l : (l : ℤ) * u₀ = c₀ + p₀ * (y : ℤ) ^ 2 - ξ := by rw [hu₀]; exact Int.mul_ediv_cancel' hp0d
  -- the conclusion
  refine ⟨ε, A, lo, hi, k₀, p₀, u₀, z₀, U, V, cq, hw, hpar', fun j h hj hh hcong htri => ?_⟩
  -- positions
  have hqlj : |(q : ℤ) * lam * j| ≤ q * lam * H₀ := by
    rw [abs_mul, abs_of_nonneg (by positivity : (0 : ℤ) ≤ q * lam)]
    exact mul_le_mul_of_nonneg_left hj.le (by positivity)
  obtain ⟨hqj1, hqj2⟩ := abs_le.mp hqlj
  obtain ⟨hh1, hh2⟩ := abs_lt.mp hh
  have hlh1 : (l : ℤ) * 2 ≤ l * h := mul_le_mul_of_nonneg_left (by linarith) hl0.le
  have hlh2 : (l : ℤ) * h ≤ l * (2 * S) := mul_le_mul_of_nonneg_left (by linarith) hl0.le
  have hse : (l : ℤ) * (2 * S + 2) ≤ (E : ℤ) - 3 := by
    have h' : ((l * (2 * S + 2) + 3 : ℕ) : ℚ) ≤ (E : ℚ) := by push_cast at se ⊢; linarith
    have h'' : l * (2 * S + 2) + 3 ≤ E := by exact_mod_cast h'
    have h3 : ((l * (2 * S + 2) + 3 : ℕ) : ℤ) ≤ E := by exact_mod_cast h''
    push_cast at h3; linarith
  refine ⟨by linarith, by linarith, by linarith, by nlinarith, ?_⟩
  -- the representative `z'` and the coordinate `w`
  obtain ⟨z', hz'P, hz'R⟩ := k5a_triP htri
  obtain ⟨hw1, hw2⟩ := hz₀ z' hz'R
  obtain ⟨w, hwd⟩ : ∃ w : ℤ, w = ξ + l * z' := ⟨_, rfl⟩
  rw [← hwd] at hw1 hw2
  have hPd1 : (P : ℤ) ∣ U * (j * (j - 1) / 2) + V * j + cq - (u₀ + h * (y : ℤ) ^ 2) := Int.dvd_of_emod_eq_zero hcong
  have hPd2 : (P : ℤ) ∣ z' - (u₀ + h * (y : ℤ) ^ 2) := Int.dvd_of_emod_eq_zero hz'P
  obtain ⟨Q, hQdef⟩ : ∃ Q : ℤ, Q = c * Z * ((k₀ + q * lam * j) * (k₀ + q * lam * j - 1) / 2) + c * H * lam * j + C := ⟨_, rfl⟩
  have hQw : (N₀ : ℤ) ∣ Q - w := by
    obtain ⟨a1, ha1⟩ := hPd1
    obtain ⟨a2, ha2⟩ := hPd2
    refine ⟨a1 - a2, ?_⟩
    rw [hQdef, hQ j, hwd, hNZ]
    linear_combination (l : ℤ) * ha1 - (l : ℤ) * ha2
  have hpw : (N₀ : ℤ) ∣ (c₀ + (p₀ + l * h) * (y : ℤ) ^ 2) - w := by
    obtain ⟨a2, ha2⟩ := hPd2
    refine ⟨-a2, ?_⟩
    rw [hwd, hNZ]
    linear_combination -hu₀l - (l : ℤ) * ha2
  obtain ⟨z, hz⟩ : ∃ z : ℤ, z = Q % N₀ := ⟨_, rfl⟩
  have hz0 : 0 ≤ z := by rw [hz]; exact Int.emod_nonneg _ hN0.ne'
  have hzN : z < N₀ := by rw [hz]; exact Int.emod_lt_of_pos _ hN0
  have hpz : (c₀ + (p₀ + l * h) * (y : ℤ) ^ 2) % N₀ = z := by
    rw [hz]
    have h1 : (c₀ + (p₀ + l * h) * (y : ℤ) ^ 2) ≡ w [ZMOD N₀] := (Int.modEq_iff_dvd.mpr (by
      have := dvd_neg.mpr hpw; rwa [neg_sub] at this))
    have h2 : Q ≡ w [ZMOD N₀] := (Int.modEq_iff_dvd.mpr (by
      have := dvd_neg.mpr hQw; rwa [neg_sub] at this))
    exact h1.trans h2.symm
  -- the lift of `z` is `w`
  have hwlift : w = z + if σ ≤ z then 0 else (N₀ : ℤ) := by
    have hQz := Int.emod_add_mul_ediv Q N₀
    rw [← hz] at hQz
    obtain ⟨b1, hb1⟩ := hQw
    have hwz : w - z = N₀ * (Q / N₀ - b1) := by linarith
    obtain ⟨kk, hkk'⟩ : ∃ kk : ℤ, kk = Q / N₀ - b1 := ⟨_, rfl⟩
    rw [← hkk'] at hwz
    have hk1 : kk ≤ 1 := by
      by_contra hc; push Not at hc
      have : (N₀ : ℤ) * 2 ≤ N₀ * kk := mul_le_mul_of_nonneg_left (by omega) hN0.le
      linarith
    have hk2 : 0 ≤ kk := by
      by_contra hc; push Not at hc
      have : (N₀ : ℤ) * kk ≤ N₀ * (-1) := mul_le_mul_of_nonneg_left (by omega) hN0.le
      linarith
    rcases (show kk = 0 ∨ kk = 1 by omega) with h0 | h1
    · rw [h0, mul_zero] at hwz
      rw [if_pos (by linarith)]; linarith
    · rw [h1, mul_one] at hwz
      rw [if_neg (by linarith)]; linarith
  -- the drift
  obtain ⟨Δ, hΔ⟩ : ∃ Δ : ℤ, Δ = Δ₀ + m * g * c * t * lam * j := ⟨_, rfl⟩
  have hΔb : |Δ - Δ₀| ≤ D₁ := by
    rw [hΔ, hD₁, show Δ₀ + m * g * c * t * lam * j - Δ₀ = (m * g * c * lam : ℤ) * (t * j) by ring, abs_mul,
      abs_of_nonneg (show (0 : ℤ) ≤ m * g * c * lam by positivity), abs_mul, ← ht']
    have : (t' : ℤ) * |j| ≤ t' * H₀ := mul_le_mul_of_nonneg_left hj.le (by positivity)
    have h0 : (0 : ℤ) ≤ m * g * c * lam := by positivity
    nlinarith
  obtain ⟨hlow, hhigh⟩ := k5a_arcAB hm0 hT0 hTN hΔb (w := w) (σ := σ) (by linarith) (by linarith)
  obtain ⟨hA0, hA1⟩ := k5a_A hm0 hgN hg0 hρ0 hρg hσ1 hσN hwlift hlow hhigh
  -- the cube digit
  have hG : (m : ℤ) ^ 3 ∣ (x : ℤ) ^ 3 * F12S.C70.poly m (k₀ + q * lam * j) -
      ((m : ℤ) ^ 2 * (g * z + ρ + 1) - m * g * σ + Δ) := by
    have hQz := Int.emod_add_mul_ediv Q N₀
    rw [← hz] at hQz
    refine ⟨Q / N₀, ?_⟩
    unfold F12S.C70.poly
    rw [hΔ, hΔ₀, hX]
    have e : (m : ℤ) ^ 3 = m ^ 2 * g * N₀ := by rw [← hgN]; ring
    rw [e]
    linear_combination ((m : ℤ) ^ 2 * ((k₀ + q * lam * j) * (k₀ + q * lam * j - 1) / 2) +
      m * (k₀ + q * lam * j) + 1) * hx3 + (m * g * c * lam * j : ℤ) * hrel - (m : ℤ) ^ 2 * g * hQdef -
      (m : ℤ) ^ 2 * g * hQz
  have hcube := k5a_round hm0 hgN hg0 hz0 hzN hρ0 hρg hG hA0 hA1
  rw [e4_cube_eq (by omega), hcube, hsq, hpz]

end F12S.R12

#print axioms F12S.R12.k5a_core
