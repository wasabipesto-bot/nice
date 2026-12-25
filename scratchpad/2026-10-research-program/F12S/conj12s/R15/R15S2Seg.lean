import R12S2Seg
import R15Defs

/-!
# Round 15, leg S2 (`R15S2Seg`): TD §1: the interior segment of `X₇`

PROVED leg of round 15 (`F12S/DESIGN-ROUND15.md` Part 3; the statement is frozen and untouched). The proof is
round 12's `seg_x7` (model module `R12S2Seg`, whose `s2_form` is stated for every `m`) with `m = 3·2^i` and `E41`.
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- S2 `seg_x7_41` (the segment of `X₇ = 3a²c − 2a³ = 27A²(3C − 2A)` at the positions
`max(2L, L + 2v) + 4 … 2L + v − 1`, `L = u + v`). Round 12's `seg_x7` with `m = 3·2^i` and `E41` -/
theorem seg_x7_41 {i n u v A C : ℕ} (hi58 : 58 ≤ i) (hA : Odd A) (hC : Odd C) (hAC : A ≠ C)
    (hAm : 3 * A < 3 * 2 ^ i) (hCm : 3 * C < 3 * 2 ^ i)
    (hd : Nat.digits (3 * 2 ^ i + 1) n = List.replicate v (3 * C) ++ List.replicate u (3 * A))
    (hN : Niceness.Nice (3 * 2 ^ i + 1) n)
    (hEu : E41 (3 * 2 ^ i) ≤ u) (hEv : E41 (3 * 2 ^ i) ≤ v) :
    ∃ (c₁ : ℤ) (c₀ : ℝ), (27 : ℤ) ∣ c₁ ∧
      Seg (3 * 2 ^ i) (3 * A) (E41 (3 * 2 ^ i)) 1 1
        (Fq (3 * 2 ^ i) (27 * (A : ℤ) ^ 2 * (3 * (C : ℤ) - 2 * (A : ℤ))) c₁ (-1) c₀)
        (((u + v + v + max u v : ℕ) : ℤ) + 4) (((2 * (u + v) + v : ℕ) : ℤ) - 1) := by
  have h2i : 2 ^ 58 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hi58
  have hM16 : 16000000 ≤ 3 * 2 ^ i := by norm_num at h2i; omega
  have hM2 : (2 : ℤ) ∣ ((3 * 2 ^ i : ℕ) : ℤ) := by
    obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
    exact ⟨3 * 2 ^ j, by push_cast; ring⟩
  generalize hM : 3 * 2 ^ i = m at hM16 hM2 hAm hCm hd hN hEu hEv ⊢
  have hE8 : 8 ≤ E41 m := by unfold E41 cdiv; omega
  have hA1 : 1 ≤ A := by obtain ⟨r, hr⟩ := hA; omega
  have hC1 : 1 ≤ C := by obtain ⟨r, hr⟩ := hC; omega
  obtain ⟨c₁, c₀, h27, hF⟩ := s2_form m A C u v (by omega) (by omega)
  refine ⟨c₁, c₀, h27, ?_⟩
  rw [show Fq m (27 * (A : ℤ) ^ 2 * (3 * (C : ℤ) - 2 * (A : ℤ))) c₁ (-1) c₀ =
    F12S.R11.Fcut m (3 * A) (3 * C) u v (F12S.R11.cut7 u v) from funext hF]
  -- `m ∤ X₇`
  have hXo : Odd (27 * (A : ℤ) ^ 2 * (3 * (C : ℤ) - 2 * (A : ℤ))) := by
    obtain ⟨a', rfl⟩ := hA
    obtain ⟨c', rfl⟩ := hC
    have hA' : Odd ((2 * a' + 1 : ℕ) : ℤ) := ⟨a', by push_cast; ring⟩
    have hC' : Odd ((2 * c' + 1 : ℕ) : ℤ) := ⟨c', by push_cast; ring⟩
    exact ((show Odd (27 : ℤ) from ⟨13, by norm_num⟩).mul hA'.pow).mul
      (((show Odd (3 : ℤ) from ⟨1, by norm_num⟩).mul hC').sub_even (even_two_mul _))
  have hX : ¬ (m : ℤ) ∣ F12S.R11.X7 (3 * A) (3 * C) := by
    intro hdv
    have h2 : (2 : ℤ) ∣ 27 * (A : ℤ) ^ 2 * (3 * (C : ℤ) - 2 * (A : ℤ)) := by
      have := dvd_trans hM2 hdv
      rw [show F12S.R11.X7 (3 * A) (3 * C) = 27 * (A : ℤ) ^ 2 * (3 * (C : ℤ) - 2 * (A : ℤ)) by
        unfold F12S.R11.X7; push_cast; ring] at this
      exact this
    exact (Int.not_even_iff_odd.mpr hXo) (even_iff_two_dvd.mpr h2)
  have hac : 3 * A ≠ 3 * C := by omega
  have hu8 : 8 ≤ u := le_trans hE8 hEu
  have hv8 : 8 ≤ v := le_trans hE8 hEv
  -- `KGe (m + 1) (3A) E`
  obtain ⟨-, -, hK⟩ := Next.c12_0_holds (m + 1) n u v (3 * A) (3 * C) (by omega) (by omega) (by omega) hac
    (by omega) (by omega) (by omega) hd hN
  have hKE : KGe (m + 1) (3 * A) (E41 m) := by
    rcases hK with h | ⟨u', hu', hu'', hok⟩
    · exact Or.inl (by omega)
    · exact Or.inr ⟨u', by omega, hu'', hok⟩
  have hcross := ((F12S.R11.cross_windows hM16 hd hN hac (by omega) hAm (by omega) hCm hu8 hv8).2.2.2 hX).1
  have h7 : F12S.R11.cut7 u v = u + v + v + max u v := rfl
  refine ⟨?_, ⟨2, (E41 m : ℤ) - 5, Lumen.Address.high (by omega) (by omega) hAm hE8 hKE⟩, ?_⟩
  · intro a k ha1 ha2 hk1 hk2
    exact hcross a k ha1 (by omega) (by rw [h7]; push_cast; omega) (by rw [h7]; push_cast; omega)
  -- the cube labels are digits of `n³`
  intro k k' hk1 hk2 hk1' hk2' heq
  obtain ⟨e1, l1⟩ := F12S.R11.l7_mid7 (by omega) hd (by omega) hAm (by omega) hCm hu8 hv8 hX k
    (by rw [h7]; push_cast at hk1 ⊢; omega) (by rw [h7]; push_cast at hk2 ⊢; omega)
  obtain ⟨e2, l2⟩ := F12S.R11.l7_mid7 (by omega) hd (by omega) hAm (by omega) hCm hu8 hv8 hX k'
    (by rw [h7]; push_cast at hk1' ⊢; omega) (by rw [h7]; push_cast at hk2' ⊢; omega)
  rw [e1, e2] at heq
  obtain ⟨-, i33, -⟩ := Next.C0.word_inj (by omega : 2 ≤ m + 1) hN
  have := i33 _ _ l1 l2 (by exact_mod_cast heq)
  have hk0 : 0 ≤ k := by push_cast at hk1; omega
  have hk0' : 0 ≤ k' := by push_cast at hk1'; omega
  omega

end F12S.R15
