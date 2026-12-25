import F12S.Next.Shapes59

/-!
# F12S.Next.Assembly59: leg A and `c12_59_holds`, DESIGN-NEXT.md §1.3
-/

namespace F12S.Next
open F12S F12S.C70 Niceness

/-! ## 3. The assembly lemmas of C12.59 -/

/-- [C12] gives a digit ≤ m with a long end -/
theorem long_digit (I : In59) {m n : ℕ} (hm : 16000000 < m) (hT : TwoRunNice (m + 1) n) :
    ∃ x, x ≤ m ∧ Long (m + 1) x := by
  obtain ⟨u, v, a, c, hu, hv, hac, ha0, ha, hc, hd, hN⟩ := hT
  obtain ⟨hL, hJ, hK⟩ := I.c12_0 (m + 1) n u v a c (by omega) hu hv hac ha0 ha hc hd hN
  have hL' : u + v = (m + 1 + 5 - 1) / 5 := hL
  have hbar : bar (m + 1 - 1) = (m + 10 - 1) / 10 := by simp only [bar, cdiv, Nat.add_sub_cancel]
  have hb : bar (m + 1 - 1) ≤ u ∨ bar (m + 1 - 1) ≤ v := by rw [hbar]; omega
  rcases hb with h | h
  · refine ⟨a, by omega, Or.inr ?_⟩
    rcases hK with h7 | ⟨u', h1, h2, h3⟩
    · exact Or.inl (by omega)
    · exact Or.inr ⟨u', by omega, h2, h3⟩
  · obtain ⟨v', h1, h2, h3⟩ := hJ
    exact ⟨c, by omega, Or.inl ⟨v', by omega, h2, h3⟩⟩

/-- a long digit is neither 0 nor m (`endpoints`) -/
theorem long_digit_range {m x : ℕ} (hm : 16000000 < m) (hx : x ≤ m) (hL : Long (m + 1) x) :
    1 ≤ x ∧ x < m := by
  obtain ⟨h0, hmm⟩ := endpoints m hm
  refine ⟨?_, ?_⟩
  · rcases Nat.eq_zero_or_pos x with rfl | h
    · exact absurd hL h0
    · exact h
  · rcases lt_or_eq_of_le hx with h | rfl
    · exact h
    · exact absurd hL hmm

/-- (9; 3; 27) is empty when 9 ∣ m -/
theorem nine_three_empty {m x : ℕ} (A τ : ℤ) (h9 : 9 ∣ m) (hg : gN m x = 9)
    (hR : 3 * (x : ℤ) ^ 3 = 9 * m * A + τ) (hτ : τ.natAbs = 27) : False := by
  have h3x : 3 ∣ x := by
    have h9x : 9 ∣ x ^ 2 := hg ▸ Nat.gcd_dvd_right m (x ^ 2)
    exact Nat.prime_three.dvd_of_dvd_pow (dvd_trans (by norm_num) h9x)
  obtain ⟨y, rfl⟩ := h3x
  obtain ⟨k, rfl⟩ := h9
  have hτ' : τ = 81 * ((y : ℤ) ^ 3 - (k : ℤ) * A) := by push_cast at hR; linear_combination -hR
  rcases Int.natAbs_eq τ with h | h <;> rw [hτ] at h <;> omega

/-- the eleven split into the six of C12.57, the four of C12.56 and (9; 3; 27) -/
theorem eleven_split (g Q T : ℕ) (h : (g, Q, T) ∈ ElevenT) :
    (g, Q, T) ∈ Six ∨ (g = 9 ∧ (Q, T) ∈ NineCls) ∨ (g, Q, T) = (9, 3, 27) := by
  simp only [ElevenT, List.mem_cons, List.mem_nil_iff, Prod.mk.injEq, or_false] at h
  rcases h with h | h | h | h | h | h | h | h | h | h | h <;> obtain ⟨rfl, rfl, rfl⟩ := h <;> decide

theorem window_of_window12 {m X : ℤ} (hm : 0 < m) (h : Window12 m X) : Window m X := by
  intro a
  obtain ⟨i, j, h1, h2, h3, h4⟩ := h a
  exact ⟨i, j, h1, h2, by omega, h4⟩

/-- a class digit has no long end unless the base is closed by a row -/
theorem class_digit_short (W : Rows) (I : In59) {m x : ℕ} (hm : 16000000 < m) (hm' : m < 9 * 10 ^ 12)
    (hA : Adm m) (h1 : 1 ≤ x) (hx : x < m) (hC : InClasses m x) :
    ¬ Long (m + 1) x ∨ NoTwoRun (m + 1) := by
  obtain ⟨Q, A, τ, hQ, hR, hgcd, hmem⟩ := hC
  rcases eleven_split _ _ _ hmem with h6 | ⟨hg9, h9c⟩ | h93
  · by_cases hE : Exc57 (gN m x) Q τ.natAbs m
    · exact Or.inr (exc57_closed W I hm hm' hA hE)
    · exact Or.inl (not_long_of_window m x hm h1 hx (I.c12_57 m x Q A τ hm hA h1 hx h6 hR hE))
  · have h9 : 9 ∣ m := hg9 ▸ Nat.gcd_dvd_left m (x ^ 2)
    by_cases hc : Cond56 m
    · have hR9 : (Q : ℤ) * (x : ℤ) ^ 3 = 9 * m * A + τ := by
        have := hR; unfold Rel at this; rw [hg9] at this; exact_mod_cast this
      exact Or.inl (not_long_of_window m x hm h1 hx (window_of_window12 (by omega)
        (I.c12_56 m x Q A τ hm hA.1 hc h1 hx hg9 h9c hR9)))
    · exact Or.inr (exc56_closed W I hm hm' hA h9 hc)
  · simp only [Prod.mk.injEq] at h93
    obtain ⟨hg9, rfl, hτ⟩ := h93
    have h9 : 9 ∣ m := hg9 ▸ Nat.gcd_dvd_left m (x ^ 2)
    have hR9 : 3 * (x : ℤ) ^ 3 = 9 * m * A + τ := by
      have := hR; unfold Rel at this; rw [hg9] at this; exact_mod_cast this
    exact (nine_three_empty A τ h9 hg9 hR9 hτ).elim

/-- **C12.59 from its own inputs**: exactly the field's type -/
theorem c12_59_holds (W : Rows) (I : In59) : ∀ m, 16000000 < m → m < 9 * 10 ^ 12 → Adm m →
    (∀ x, x ≤ m → Long (m + 1) x → InClasses m x) → NoTwoRun (m + 1) := by
  intro m hm hm' hA hcls n hT
  obtain ⟨x, hxm, hL⟩ := long_digit I hm hT
  obtain ⟨h1, hx⟩ := long_digit_range hm hxm hL
  rcases class_digit_short W I hm hm' hA h1 hx (hcls x hxm hL) with h | h
  · exact h hL
  · exact h n hT

end F12S.Next
