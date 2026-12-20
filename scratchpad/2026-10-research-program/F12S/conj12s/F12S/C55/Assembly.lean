import F12S.C55.Table

/-!
# F12S.C55.Assembly: `long_run`, `class_digit` and `c12_55_holds` (DESIGN-C55.md §3)
-/

namespace F12S.C55
open F12S F12S.C70 F12S.Next Niceness

/-- [C12]: the longer run's digit is long, interior, and its run has 10·length > m -/
theorem long_run (I : In59) {m n u v a c : ℕ} (hm : 16000000 < m) (hu : 1 ≤ u) (hv : 1 ≤ v) (hac : a ≠ c)
    (ha0 : a ≠ 0) (ha : a < m + 1) (hc : c < m + 1)
    (hd : Nat.digits (m + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (m + 1) n) :
    (m < 10 * u ∧ Long (m + 1) a ∧ 1 ≤ a ∧ a < m) ∨ (m < 10 * v ∧ Long (m + 1) c ∧ 1 ≤ c ∧ c < m) := by
  obtain ⟨hL, hJ, hK⟩ := I.c12_0 (m + 1) n u v a c (by omega) hu hv hac ha0 ha hc hd hN
  have hL' : u + v = (m + 1 + 5 - 1) / 5 := hL
  have hbar : bar (m + 1 - 1) = (m + 10 - 1) / 10 := by simp only [bar, cdiv, Nat.add_sub_cancel]
  -- `endpoints`: a long digit ≤ m is neither 0 nor m (the argument of `long_digit_range`)
  have hrange : ∀ x, x ≤ m → Long (m + 1) x → 1 ≤ x ∧ x < m := by
    intro x hxm hLx
    obtain ⟨h0, hmm⟩ := endpoints m hm
    refine ⟨?_, ?_⟩
    · rcases Nat.eq_zero_or_pos x with rfl | h
      · exact absurd hLx h0
      · exact h
    · rcases lt_or_eq_of_le hxm with h | rfl
      · exact h
      · exact absurd hLx hmm
  rcases le_total v u with h | h
  · -- the low-order run (digit a, length u) is the longer
    have hb : bar (m + 1 - 1) ≤ u := by rw [hbar]; omega
    have hLa : Long (m + 1) a := by
      refine Or.inr ?_
      rcases hK with h7 | ⟨u', h1, h2, h3⟩
      · exact Or.inl (by omega)
      · exact Or.inr ⟨u', by omega, h2, h3⟩
    obtain ⟨h1, h2⟩ := hrange a (by omega) hLa
    exact Or.inl ⟨by omega, hLa, h1, h2⟩
  · -- the high-order run (digit c, length v) is the longer
    have hb : bar (m + 1 - 1) ≤ v := by rw [hbar]; omega
    have hLc : Long (m + 1) c := by
      obtain ⟨v', h1, h2, h3⟩ := hJ
      exact Or.inl ⟨v', by omega, h2, h3⟩
    obtain ⟨h1, h2⟩ := hrange c (by omega) hLc
    exact Or.inr ⟨by omega, hLc, h1, h2⟩

/-- a long class digit is impossible (the leaves 3, 5, 6, 7 for one digit) -/
theorem class_digit (W : Rows) (I : In59) (N : In55) {m x Q : ℕ} {A τ : ℤ}
    (hm : 9 * 10 ^ 12 ≤ m) (hA : Adm m) (h6 : m6 m ≠ 1) (h1 : 1 ≤ x) (hx : x < m) (hL : Long (m + 1) x)
    (hR : Rel m x (gN m x) Q A τ) (hg : Int.gcd A (Q : ℤ) = 1) (hE : (gN m x, Q, τ.natAbs) ∈ ElevenT)
    (hpair : gN m x = 7 → IsGPow2 7 m → False) : NoTwoRun (m + 1) := by
  have hm12 : (9 : ℕ) * 10 ^ 12 = 9000000000000 := by norm_num
  have hm0 : 16000000 < m := by omega
  -- Leaf 6: (4; 2; 16), A odd, by `c12_55f`
  by_cases hF : (gN m x, Q, τ.natAbs) = (4, 2, 16)
  · simp only [Prod.mk.injEq] at hF
    obtain ⟨hg4, rfl, hτ⟩ := hF
    have hR4 : Rel m x 4 2 A τ := hg4 ▸ hR
    have hA2 : Int.gcd 2 A = 1 := by rw [Int.gcd_comm]; exact_mod_cast hg
    exact absurd hL (N.c12_55f m x A τ hm hA h1 hx hg4 hR4 hτ hA2)
  -- Leaf 5: g = 9 with 7 ≤ m₆ ≤ 10,560, by `c12_55n` and the window
  by_cases h9 : gN m x = 9 ∧ 7 ≤ m6 m ∧ m6 m ≤ 10560
  · obtain ⟨hg9, h7, h10⟩ := h9
    have hR9 : Rel m x 9 Q A τ := hg9 ▸ hR
    have hE9 : (9, Q, τ.natAbs) ∈ ElevenT := hg9 ▸ hE
    exact absurd hL (not_long_of_window m x hm0 h1 hx (window_of_window20 (by omega)
      (N.c12_55n m x Q A τ hm h1 hx hg9 hR9 hE9 h7 h10)))
  -- otherwise: the table of Theorem L₀ + Proposition L′
  have hQA : Int.gcd (Q : ℤ) A = 1 := by rw [Int.gcd_comm]; exact hg
  have hT := N.c12_43L0 m x Q A τ (by omega) hA h1 hx hR hQA hE hL
  by_cases hb : 10560 < m6 m
  · -- Leaf 3: G·P
    exact gp_closed W hm (tab_big hT hb)
  · have h7 := m6_ge7 (by omega) hA h6
    rcases tab_small hm hT (by omega) (by omega) with h | h | ⟨h, hP⟩
    · exact absurd ⟨h, h7, by omega⟩ h9
    · exact absurd h hF
    · simp only [Prod.mk.injEq] at h
      exact (hpair h.1 hP).elim

/-- **C12.55 from its own inputs**: the field's type -/
theorem c12_55_holds (W : Rows) (I : In59) (c62 : F62) (c63i : F63i) (N : In55) :
    ∀ m, 9 * 10 ^ 12 ≤ m → NoTwoRun (m + 1) := by
  intro m hm n ⟨u, v, a, c, hu, hv, hac, ha0, ha, hc, hd, hN⟩
  by_cases hA : Adm m
  swap
  · exact propV_holds (m + 1) n (by omega)
      (by simp only [Adm, not_and_or, not_not] at hA; rcases hA with h | h <;> simp_all) hN
  by_cases h6 : m6 m = 1
  · exact smooth_rows W I N hm hA h6 n ⟨u, v, a, c, hu, hv, hac, ha0, ha, hc, hd, hN⟩
  have hT : TwoRunNice (m + 1) n := ⟨u, v, a, c, hu, hv, hac, ha0, ha, hc, hd, hN⟩
  -- the longer run's digit x, with its run length
  rcases long_run I (by omega) hu hv hac ha0 ha hc hd hN with ⟨hlen, hL, h1, hx⟩ | ⟨hlen, hL, h1, hx⟩
  · by_cases hcop : Nat.Coprime a m
    · exact absurd hL (c62 m a (by omega) h1 hx hcop)
    · obtain ⟨Q, A, τ, hR, hg, hE⟩ := c63i m a (by omega) hA h1 hx (g_gt_one (by omega) hcop) hL
      by_cases h7 : gN m a = 7 ∧ IsGPow2 7 m
      · obtain ⟨i, hi⟩ := h7.2
        have h7a := h7.1
        subst hi
        exact absurd ⟨by omega, h7a⟩ (N.c12_55s i n u v a c (seven_range hm) hu hv hac ha0 ha hc hd hN).1
      · exact class_digit W I N hm hA h6 h1 hx hL hR hg hE (fun p q => h7 ⟨p, q⟩) n hT
  · by_cases hcop : Nat.Coprime c m
    · exact absurd hL (c62 m c (by omega) h1 hx hcop)
    · obtain ⟨Q, A, τ, hR, hg, hE⟩ := c63i m c (by omega) hA h1 hx (g_gt_one (by omega) hcop) hL
      by_cases h7 : gN m c = 7 ∧ IsGPow2 7 m
      · obtain ⟨i, hi⟩ := h7.2
        have h7c := h7.1
        subst hi
        exact absurd ⟨by omega, h7c⟩ (N.c12_55s i n u v a c (seven_range hm) hu hv hac ha0 ha hc hd hN).2
      · exact class_digit W I N hm hA h6 h1 hx hL hR hg hE (fun p q => h7 ⟨p, q⟩) n hT

end F12S.C55
