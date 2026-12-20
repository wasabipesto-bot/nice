import F12S.Next.Assembly59

/-!
# F12S.Next.Assembly63: `c12_63_holds` (C12.63 (ii) from its own inputs), DESIGN-NEXT.md §1.3
-/

namespace F12S.Next
open F12S F12S.C70 Niceness

/-! ## 4. C12.63 (ii) from its own inputs -/

theorem c12_63_holds (W : Rows) (I : In59) (J : In63) : ∀ m, 10 ^ 9 ≤ m → NoTwoRun (m + 1) := by
  intro m hm
  by_cases h9 : 9 * 10 ^ 12 ≤ m
  · exact J.c12_55 m h9
  by_cases hA : Adm m
  · refine c12_59_holds W I m (by omega) (by omega) hA ?_
    intro x hxm hL
    obtain ⟨h1, hx⟩ := long_digit_range (by omega) hxm hL
    by_cases hc : Nat.Coprime x m
    · exact absurd hL (J.c12_62 m x hm h1 hx hc)
    · obtain ⟨Q, A, τ, hR, hg, hmem⟩ :=
        J.c12_63i m x hm hA h1 hx (g_gt_one (by omega) hc) hL
      have hQ : 1 ≤ Q := by
        have h := hmem
        simp only [ElevenT, List.mem_cons, List.mem_nil_iff, Prod.mk.injEq, or_false] at h
        omega
      exact ⟨Q, A, τ, hQ, hR, by rw [Int.gcd_comm]; exact hg, hmem⟩
  · intro n ⟨u, v, a, c, _, _, _, _, _, _, _, hN⟩
    exact propV_holds (m + 1) n (by omega)
      (by simp only [Adm, not_and_or, not_not] at hA; rcases hA with h | h <;> simp_all) hN

end F12S.Next
