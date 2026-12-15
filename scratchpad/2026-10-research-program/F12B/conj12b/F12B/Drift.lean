import F12B.Fourier

/-!
# F12B.Drift: the drift estimate on the classes modulo `2r` (PROOF §3.2; CHECK-C §1(e), G5)
-/

namespace F12B

open Finset WeylTop

/-- a sum over `0 ≤ k < N` split into the residue classes modulo `q` -/
theorem sum_range_classes (q N : ℕ) (hq : 1 ≤ q) (F : ℕ → ℂ) :
    ∑ k ∈ range N, F k = ∑ ρ ∈ range q, ∑ i ∈ range ((N + q - 1 - ρ) / q), F (ρ + q * i) := by
  rw [Finset.sum_sigma']
  refine Finset.sum_nbij' (fun k => (⟨k % q, k / q⟩ : (_ : ℕ) × ℕ)) (fun x => x.1 + q * x.2)
    ?_ ?_ ?_ ?_ ?_
  · intro k hk
    simp only [Finset.mem_range, Finset.mem_sigma] at hk ⊢
    have h1 := Nat.div_add_mod k q
    have h2 := Nat.mod_lt k (show q > 0 by omega)
    refine ⟨h2, ?_⟩
    rw [Nat.lt_iff_add_one_le, Nat.le_div_iff_mul_le (by omega)]
    generalize k / q = a at *
    generalize k % q = r at *
    rw [Nat.add_mul, one_mul, mul_comm]
    generalize q * a = t at *
    omega
  · rintro ⟨ρ, i⟩ hx
    simp only [Finset.mem_range, Finset.mem_sigma] at hx ⊢
    obtain ⟨hρ, hi⟩ := hx
    rw [Nat.lt_iff_add_one_le, Nat.le_div_iff_mul_le (by omega)] at hi
    rw [Nat.add_mul, one_mul, mul_comm] at hi
    generalize q * i = t at *
    omega
  · intro k _
    exact Nat.mod_add_div k q
  · rintro ⟨ρ, i⟩ hx
    simp only [Finset.mem_range, Finset.mem_sigma] at hx
    have e1 : (ρ + q * i) % q = ρ := by
      rw [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hx.1]
    have e2 : (ρ + q * i) / q = i := by
      rw [Nat.add_mul_div_left _ _ (by omega), Nat.div_eq_of_lt hx.1, zero_add]
    simp only [e1, e2]
  · intro k _
    simp only [Nat.mod_add_div k q]

/-- along a class modulo `2r` the cube phase numerator moves by `-2 r i X m` up to `m² r ℤ` -/
theorem qY_class (m : ℕ) (X U α β : ℤ) (r k₀ i : ℕ) :
    ∃ w : ℤ, qY m X U α β (k₀ + 2 * r * i)
      = qY m X U α β k₀ - (m : ℤ) * (2 * r * i * X) + (m : ℤ) ^ 2 * (r * w) := by
  refine ⟨2 * i * β + X * (2 * i * k₀ + i * (2 * r * i - 1)), ?_⟩
  have h1 := F12.choose_two_mul_two (k₀ + 2 * r * i)
  have h2 := F12.choose_two_mul_two k₀
  push_cast at h1 h2
  have h3 : (2 : ℤ) * (((k₀ + 2 * r * i).choose 2 : ℕ) : ℤ)
      = 2 * (((k₀.choose 2 : ℕ) : ℤ) + r * (2 * i * k₀ + i * (2 * r * i - 1))) := by
    linear_combination h1 - h2
  have key : (((k₀ + 2 * r * i).choose 2 : ℕ) : ℤ)
      = ((k₀.choose 2 : ℕ) : ℤ) + r * (2 * i * k₀ + i * (2 * r * i - 1)) :=
    mul_left_cancel₀ two_ne_zero h3
  unfold qY
  rw [key]
  push_cast
  ring

/-- `|x| ≤ ‖x‖` when `|x| ≤ 1/2` -/
theorem abs_le_distInt_drift {x : ℝ} (hx : |x| ≤ 1 / 2) : |x| ≤ distInt x := by
  unfold distInt
  rcases eq_or_ne (round x) 0 with h | h
  · simp [h]
  · have h1 : (1 : ℝ) ≤ |((round x : ℤ) : ℝ)| := by
      have : (1 : ℤ) ≤ |round x| := Int.one_le_abs h
      exact_mod_cast this
    have h2 := abs_sub_abs_le_abs_sub ((round x : ℤ) : ℝ) x
    rw [abs_sub_comm] at h2
    linarith

/-- **the drift bound**: if `r ν = p m` and `e₀ ≡ 2 p X (mod m)`, `0 < 2|e₀| ≤ m`, then
`|Σ_k e(ν Y(k)/m³)| ≤ r m / |e₀|` -/
theorem drift_bound {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (ν r p e₀ : ℤ) (hr : 1 ≤ r)
    (hrep : r * ν = p * m) (he : (m : ℤ) ∣ 2 * p * X - e₀) (he0 : e₀ ≠ 0) (he1 : 2 * |e₀| ≤ m) :
    ‖∑ i ∈ range N, ee ((ν : ℝ) * (qY m X U α β (k₁ + i) : ℝ) / (m : ℝ) ^ 3)‖ * |(e₀ : ℝ)|
      ≤ r * m := by
  obtain ⟨R, rfl⟩ : ∃ R : ℕ, r = (R : ℤ) := ⟨r.toNat, by omega⟩
  have hR : 1 ≤ R := by exact_mod_cast hr
  obtain ⟨z, hz⟩ := he
  have hm0 : (0 : ℝ) < m := by
    have : (0 : ℕ) < m := by omega
    exact_mod_cast this
  have hrep' : (R : ℝ) * ν = p * m := by exact_mod_cast hrep
  have hz' : 2 * (p : ℝ) * X - e₀ = m * z := by exact_mod_cast hz
  -- the distance of the ratio to the integers
  have hd : |(e₀ : ℝ)| / m ≤ distInt (-(e₀ : ℝ) / m) := by
    have habs : |(-(e₀ : ℝ) / m)| = |(e₀ : ℝ)| / m := by
      rw [abs_div, abs_neg, abs_of_pos hm0]
    have hhalf : |(-(e₀ : ℝ) / m)| ≤ 1 / 2 := by
      rw [habs, div_le_iff₀ hm0]
      have : 2 * |(e₀ : ℝ)| ≤ m := by exact_mod_cast he1
      linarith
    rw [← habs]
    exact abs_le_distInt_drift hhalf
  set F : ℕ → ℂ := fun i => ee ((ν : ℝ) * (qY m X U α β (k₁ + i) : ℝ) / (m : ℝ) ^ 3) with hF
  rw [sum_range_classes (2 * R) N (by omega) F]
  have hclass : ∀ ρ n : ℕ, ‖∑ t ∈ range n, F (ρ + 2 * R * t)‖ * |(e₀ : ℝ)| ≤ m / 2 := by
    intro ρ n
    have hpt : ∀ t : ℕ, F (ρ + 2 * R * t)
        = ee ((ν : ℝ) * (qY m X U α β (k₁ + ρ) : ℝ) / (m : ℝ) ^ 3 + (-(e₀ : ℝ) / m) * t) := by
      intro t
      obtain ⟨w, hw⟩ := qY_class m X U α β R (k₁ + ρ) t
      simp only [hF]
      rw [← add_assoc, hw]
      generalize qY m X U α β (k₁ + ρ) = Q
      have hint : (ν : ℝ) * (((Q - (m : ℤ) * (2 * R * t * X) + (m : ℤ) ^ 2 * (R * w) : ℤ)) : ℝ)
            / (m : ℝ) ^ 3
          = ((ν : ℝ) * (Q : ℝ) / (m : ℝ) ^ 3 + (-(e₀ : ℝ) / m) * t)
            + ((-(z * t) + p * w : ℤ) : ℝ) := by
        have hmne : (m : ℝ) ≠ 0 := ne_of_gt hm0
        have hμ : (m : ℝ) * (m : ℝ)⁻¹ = 1 := mul_inv_cancel₀ hmne
        push_cast
        simp only [div_eq_mul_inv, ← inv_pow]
        generalize (m : ℝ)⁻¹ = μ at hμ ⊢
        linear_combination ((w : ℝ) * (m : ℝ) ^ 2 * μ ^ 3 - 2 * (t : ℝ) * X * m * μ ^ 3) * hrep'
          + (-((t : ℝ) * μ)) * hz'
          + ((p : ℝ) * w * ((m : ℝ) ^ 2 * μ ^ 2 + m * μ + 1)
              - 2 * (p : ℝ) * t * X * μ * (m * μ + 1) - z * t) * hμ
      rw [hint, ee_add, ee_intCast, mul_one]
    rw [Finset.sum_congr rfl (fun t _ => hpt t)]
    have hb := linear_sum_bound ((ν : ℝ) * (qY m X U α β (k₁ + ρ) : ℝ) / (m : ℝ) ^ 3)
      (-(e₀ : ℝ) / m) n
    set S := ‖∑ t ∈ range n, ee ((ν : ℝ) * (qY m X U α β (k₁ + ρ) : ℝ) / (m : ℝ) ^ 3
      + (-(e₀ : ℝ) / m) * (t : ℝ))‖
    have hS : 0 ≤ S := norm_nonneg _
    have h1 : S * (|(e₀ : ℝ)| / m) ≤ 1 / 2 :=
      le_trans (mul_le_mul_of_nonneg_left hd hS) hb
    have h2 : S * |(e₀ : ℝ)| = m * (S * (|(e₀ : ℝ)| / m)) := by
      field_simp
    rw [h2]
    calc (m : ℝ) * (S * (|(e₀ : ℝ)| / m)) ≤ m * (1 / 2) :=
          mul_le_mul_of_nonneg_left h1 hm0.le
      _ = m / 2 := by ring
  calc ‖∑ ρ ∈ range (2 * R), ∑ t ∈ range ((N + 2 * R - 1 - ρ) / (2 * R)), F (ρ + 2 * R * t)‖
        * |(e₀ : ℝ)|
      ≤ (∑ ρ ∈ range (2 * R), ‖∑ t ∈ range ((N + 2 * R - 1 - ρ) / (2 * R)), F (ρ + 2 * R * t)‖)
        * |(e₀ : ℝ)| := mul_le_mul_of_nonneg_right (norm_sum_le _ _) (abs_nonneg _)
    _ = ∑ ρ ∈ range (2 * R), ‖∑ t ∈ range ((N + 2 * R - 1 - ρ) / (2 * R)), F (ρ + 2 * R * t)‖
        * |(e₀ : ℝ)| := Finset.sum_mul _ _ _
    _ ≤ ∑ ρ ∈ range (2 * R), (m : ℝ) / 2 := Finset.sum_le_sum (fun ρ _ => hclass ρ _)
    _ = ((R : ℤ) : ℝ) * m := by
      rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
      push_cast
      ring

end F12B
