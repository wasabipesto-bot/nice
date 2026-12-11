import DigitSumCrude.Moments
import DigitSumCrude.MaxLip

/-!
# The flatness pair `(Lo, Hi)` for `core_B` (BLUEPRINT §3.15, D6.7)
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- a Lipschitz step bound integrates along integer paths -/
theorem lip_path (f : ℤ → ℝ) (L : ℝ) (h : ∀ x, |f (x + 1) - f x| ≤ L) :
    ∀ (n : ℕ) (y : ℤ), |f (y + n) - f y| ≤ n * L := by
  intro n
  induction n with
  | zero => intro y; simp
  | succ n ih =>
    intro y
    have h1 := ih y
    have h2 := h (y + n)
    have e : f (y + ((n + 1 : ℕ) : ℤ)) - f y = (f (y + n + 1) - f (y + n)) + (f (y + n) - f y) := by
      push_cast; rw [add_assoc]; ring
    rw [e]
    push_cast
    calc _ ≤ |f (y + n + 1) - f (y + n)| + |f (y + n) - f y| := abs_add_le _ _
      _ ≤ L + n * L := add_le_add h2 h1
      _ = (n + 1) * L := by ring

theorem lip_int (f : ℤ → ℝ) (L : ℝ) (h : ∀ x, |f (x + 1) - f x| ≤ L) {a c : ℤ} (hac : a ≤ c) :
    |f c - f a| ≤ (c - a : ℤ) * L := by
  obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le (by omega : 0 ≤ c - a)
  have hc : c = a + n := by omega
  subst hc
  have := lip_path f L h n a
  simpa using this

/-- D6.7 -/
theorem U_flat {b N : ℕ} (D : ℕ) (s : ℤ) (hb : 10 ≤ b) (hR : 3 ≤ N.sqrt)
    (hN : 8 * b * N ≤ 2 ^ (N / 2))
    (hwin : ∀ v : ℤ, 0 ≤ v → v ≤ 2 * D * ((b : ℤ) - 1) →
      4 * |2 * (s - v) - N * ((b : ℤ) - 1)| ≤ (b : ℤ) * N.sqrt) :
    ∃ Lo Hi : ℝ, 1 / (48 * (b : ℝ) * N.sqrt) ≤ Lo ∧ (Hi - Lo) / Lo ≤ 292032 * D / N.sqrt ∧
      ∀ v : ℤ, 0 ≤ v → v ≤ 2 * D * ((b : ℤ) - 1) → Lo ≤ U b N (s - v) ∧ U b N (s - v) ≤ Hi := by
  have hb0 : 0 < b := by omega
  have hRN : N.sqrt ^ 2 ≤ N := Nat.sqrt_le' N
  set R : ℕ := N.sqrt with hRdef
  -- the two halves
  set R' : ℕ := R / 2 with hR'
  have hR'1 : 1 ≤ R' := by omega
  have hR3 : R ≤ 3 * R' := by omega
  have hR'sq : R' ^ 2 ≤ N / 2 := by
    have : (2 * R') ^ 2 ≤ R ^ 2 := Nat.pow_le_pow_left (by omega) 2
    have : 4 * R' ^ 2 ≤ N := by nlinarith
    generalize R' ^ 2 = a at *
    omega
  have hN1 : N / 2 ≤ N - N / 2 := by omega
  have hpow : 2 ^ (N / 2) ≤ 2 ^ (N - N / 2) := Nat.pow_le_pow_right (by norm_num) hN1
  have hNa : 4 * b * (N / 2) ≤ 2 ^ (N / 2) := le_trans (by
    have : N / 2 ≤ N := Nat.div_le_self N 2
    nlinarith) hN
  have hNb : 4 * b * (N - N / 2) ≤ 2 ^ (N - N / 2) := le_trans (by
    have : N - N / 2 ≤ N := Nat.sub_le N _
    nlinarith) (hN.trans hpow)
  have hbr : (10 : ℝ) ≤ b := by exact_mod_cast hb
  have hRr : (3 : ℝ) ≤ R := by exact_mod_cast hR
  have hR'r : (1 : ℝ) ≤ R' := by exact_mod_cast hR'1
  have hR3r : (R : ℝ) ≤ 3 * R' := by exact_mod_cast hR3
  have h39 : 13 / ((b : ℝ) * R') ≤ 39 / ((b : ℝ) * R) := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith
  have hm1 : ∀ x, U b (N / 2) x ≤ 39 / ((b : ℝ) * R) := fun x =>
    (U_le hb hR'1 hR'sq hNa x).trans h39
  have hm2 : ∀ x, U b (N - N / 2) x ≤ 39 / ((b : ℝ) * R) := fun x =>
    (U_le hb hR'1 (hR'sq.trans hN1) hNb x).trans h39
  set L : ℝ := 2 * (39 / ((b : ℝ) * R)) * (39 / ((b : ℝ) * R)) with hL
  have hlip : ∀ x, |U b N (x + 1) - U b N x| ≤ L := by
    intro x
    have := U_lip hb0 (N / 2) (N - N / 2) _ _ hm1 hm2 x
    rwa [Nat.add_sub_cancel' (Nat.div_le_self N 2)] at this
  have hL0 : 0 ≤ L := by rw [hL]; positivity
  -- the least value on the window
  set W := Icc (0 : ℤ) (2 * D * ((b : ℤ) - 1)) with hW
  have hM0 : (0 : ℤ) ≤ 2 * D * ((b : ℤ) - 1) :=
    mul_nonneg (by positivity) (by have : (1 : ℤ) ≤ b := by exact_mod_cast hb0
                                   omega)
  have hWne : W.Nonempty := ⟨0, by rw [hW, mem_Icc]; exact ⟨le_rfl, hM0⟩⟩
  obtain ⟨v₀, hv₀, hmin⟩ := W.exists_min_image (fun v => U b N (s - v)) hWne
  rw [hW, mem_Icc] at hv₀
  have hLo : 1 / (48 * (b : ℝ) * R) ≤ U b N (s - v₀) :=
    U_lower (by omega) (by omega) (s - v₀) (hwin v₀ hv₀.1 hv₀.2)
  refine ⟨U b N (s - v₀), U b N (s - v₀) + (2 * D * ((b : ℝ) - 1)) * L, hLo, ?_, ?_⟩
  · have hLopos : 0 < U b N (s - v₀) := lt_of_lt_of_le (by positivity) hLo
    rw [add_sub_cancel_left, div_le_iff₀ hLopos]
    have hD : (0 : ℝ) ≤ D := Nat.cast_nonneg D
    have e1 : 2 * D * ((b : ℝ) - 1) * L = 6084 * D * ((b : ℝ) - 1) / ((b : ℝ) ^ 2 * (R : ℝ) ^ 2) := by
      rw [hL]; field_simp; ring
    have e2 : 292032 * (D : ℝ) / R * (1 / (48 * (b : ℝ) * R)) = 6084 * D / ((b : ℝ) * (R : ℝ) ^ 2) := by
      field_simp; ring
    have h3 : 6084 * (D : ℝ) * ((b : ℝ) - 1) / ((b : ℝ) ^ 2 * (R : ℝ) ^ 2)
        ≤ 6084 * D / ((b : ℝ) * (R : ℝ) ^ 2) := by
      rw [div_le_div_iff₀ (by positivity) (by positivity)]
      have h0 : 0 ≤ (D : ℝ) * (b : ℝ) * (R : ℝ) ^ 2 := by positivity
      have e : 6084 * (D : ℝ) * ((b : ℝ) - 1) * ((b : ℝ) * (R : ℝ) ^ 2)
          = 6084 * (D : ℝ) * ((b : ℝ) ^ 2 * (R : ℝ) ^ 2) - 6084 * ((D : ℝ) * (b : ℝ) * (R : ℝ) ^ 2) := by
        ring
      linarith
    have h4 : 292032 * (D : ℝ) / R * (1 / (48 * (b : ℝ) * R)) ≤ 292032 * D / R * U b N (s - v₀) :=
      mul_le_mul_of_nonneg_left hLo (by positivity)
    rw [e1]; linarith
  · intro v hv0 hv1
    have hvW : v ∈ W := by rw [hW, mem_Icc]; exact ⟨hv0, hv1⟩
    refine ⟨hmin v hvW, ?_⟩
    have hdist : |U b N (s - v) - U b N (s - v₀)| ≤ (2 * D * ((b : ℝ) - 1)) * L := by
      rcases le_total v v₀ with h | h
      · have := lip_int (U b N) L hlip (by omega : s - v₀ ≤ s - v)
        refine this.trans (mul_le_mul_of_nonneg_right ?_ hL0)
        have : ((s - v - (s - v₀) : ℤ) : ℝ) ≤ ((2 * D * ((b : ℤ) - 1) : ℤ) : ℝ) := by
          exact_mod_cast (by omega : s - v - (s - v₀) ≤ 2 * D * ((b : ℤ) - 1))
        push_cast at this ⊢; linarith
      · have := lip_int (U b N) L hlip (by omega : s - v ≤ s - v₀)
        rw [abs_sub_comm]
        refine this.trans (mul_le_mul_of_nonneg_right ?_ hL0)
        have : ((s - v₀ - (s - v) : ℤ) : ℝ) ≤ ((2 * D * ((b : ℤ) - 1) : ℤ) : ℝ) := by
          exact_mod_cast (by omega : s - v₀ - (s - v) ≤ 2 * D * ((b : ℤ) - 1))
        push_cast at this ⊢; linarith
    have := (abs_le.1 hdist).2
    linarith

end DigitSum
