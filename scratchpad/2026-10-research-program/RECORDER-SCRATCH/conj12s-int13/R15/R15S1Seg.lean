import R12S1Seg
import R15Defs

/-!
# Round 15, leg S1 (`R15S1Seg`): TD §1: the interior segment of `X₁`

PROVED leg of round 15 (`F12S/DESIGN-ROUND15.md` Part 3; the statement is frozen and untouched). The proof is
round 12's `seg_x1` (model module `R12S1Seg`, whose `s1_form` is stated for every `m`) with `m = 3·2^i` and `E41`.
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- S1 `seg_x1_41` (TD §1 with XII8 §0 and Lemma 3: the segment of `X₁ = 3ac² − 2c³ = 27C²(3A − 2C)` at the
positions `v + 4 … v + min(u, v) − 1`, `η = −1`, linear coefficient divisible by 27). Round 12's `seg_x1` with
`m = 3·2^i` and `E41` -/
theorem seg_x1_41 {i n u v A C : ℕ} (hi58 : 58 ≤ i) (hA : Odd A) (hC : Odd C) (hAC : A ≠ C)
    (hAm : 3 * A < 3 * 2 ^ i) (hCm : 3 * C < 3 * 2 ^ i)
    (hd : Nat.digits (3 * 2 ^ i + 1) n = List.replicate v (3 * C) ++ List.replicate u (3 * A))
    (hN : Niceness.Nice (3 * 2 ^ i + 1) n)
    (hEu : E41 (3 * 2 ^ i) ≤ u) (hEv : E41 (3 * 2 ^ i) ≤ v) :
    ∃ (c₁ : ℤ) (c₀ : ℝ), (27 : ℤ) ∣ c₁ ∧
      Seg (3 * 2 ^ i) (3 * A) (E41 (3 * 2 ^ i)) 1 1
        (Fq (3 * 2 ^ i) (27 * (C : ℤ) ^ 2 * (3 * (A : ℤ) - 2 * (C : ℤ))) c₁ (-1) c₀)
        ((v : ℤ) + 4) ((v : ℤ) + ((min u v : ℕ) : ℤ) - 1) := by
  have h2i : 2 ^ 58 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hi58
  have hM16 : 16000000 ≤ 3 * 2 ^ i := by norm_num at h2i; omega
  have hM2 : (2 : ℤ) ∣ ((3 * 2 ^ i : ℕ) : ℤ) := by
    obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
    exact ⟨3 * 2 ^ j, by push_cast; ring⟩
  generalize hM : 3 * 2 ^ i = m at hM16 hM2 hAm hCm hd hN hEu hEv ⊢
  have hE8 : 8 ≤ E41 m := by unfold E41 cdiv; omega
  have hA1 : 1 ≤ A := by obtain ⟨r, hr⟩ := hA; omega
  have hC1 : 1 ≤ C := by obtain ⟨r, hr⟩ := hC; omega
  have hw : 1 ≤ min u v := by have := le_min (le_trans hE8 hEu) (le_trans hE8 hEv); omega
  obtain ⟨c₁, c₀, h27, hF⟩ := s1_form m A C u v hw
  refine ⟨c₁, c₀, h27, ?_⟩
  rw [show Fq m (27 * (C : ℤ) ^ 2 * (3 * (A : ℤ) - 2 * (C : ℤ))) c₁ (-1) c₀ =
    F12S.R8.S.Fmid m (3 * A) (3 * C) u v from funext hF]
  -- `m ∤ X`
  have hXo : Odd (27 * (C : ℤ) ^ 2 * (3 * (A : ℤ) - 2 * (C : ℤ))) := by
    obtain ⟨a', rfl⟩ := hA
    obtain ⟨c', rfl⟩ := hC
    have hA' : Odd ((2 * a' + 1 : ℕ) : ℤ) := ⟨a', by push_cast; ring⟩
    have hC' : Odd ((2 * c' + 1 : ℕ) : ℤ) := ⟨c', by push_cast; ring⟩
    exact ((show Odd (27 : ℤ) from ⟨13, by norm_num⟩).mul hC'.pow).mul
      (((show Odd (3 : ℤ) from ⟨1, by norm_num⟩).mul hA').sub_even (even_two_mul _))
  have hX : ¬ (m : ℤ) ∣ ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f),
      F12S.R8.S.cubeCoef (3 * A) (3 * C) u v f := by
    rw [s1_X_eq hw]
    intro hdv
    have h2 : (2 : ℤ) ∣ 27 * (C : ℤ) ^ 2 * (3 * (A : ℤ) - 2 * (C : ℤ)) := by
      have := dvd_trans hM2 hdv
      rw [show 3 * ((3 * A : ℕ) : ℤ) * ((3 * C : ℕ) : ℤ) ^ 2 - 2 * ((3 * C : ℕ) : ℤ) ^ 3 =
        27 * (C : ℤ) ^ 2 * (3 * (A : ℤ) - 2 * (C : ℤ)) by push_cast; ring] at this
      exact this
    exact (Int.not_even_iff_odd.mpr hXo) (even_iff_two_dvd.mpr h2)
  have hac : 3 * A ≠ 3 * C := by omega
  -- `KGe (m + 1) (3A) E`
  obtain ⟨-, -, hK⟩ := Next.c12_0_holds (m + 1) n u v (3 * A) (3 * C) (by omega) (by omega) (by omega) hac
    (by omega) (by omega) (by omega) hd hN
  have hKE : KGe (m + 1) (3 * A) (E41 m) := by
    rcases hK with h | ⟨u', hu', hu'', hok⟩
    · exact Or.inl (by omega)
    · exact Or.inr ⟨u', by omega, hu'', hok⟩
  refine ⟨F12S.R8.S.middle_runs hM16 hd hN hac (by omega) hAm (by omega) hCm hE8 hEu hEv hX,
    ⟨2, (E41 m : ℤ) - 5, Lumen.Address.high (by omega) (by omega) hAm hE8 hKE⟩, ?_⟩
  -- the cube labels are digits of `n³`
  intro k k' hk1 hk2 hk1' hk2' heq
  obtain ⟨kn, rfl⟩ : ∃ kn : ℕ, k = kn := ⟨k.toNat, by omega⟩
  obtain ⟨kn', rfl⟩ : ∃ kn' : ℕ, k' = kn' := ⟨k'.toNat, by omega⟩
  have e1 := F12S.R8.S.mid_cube_digit (by omega) hd (by omega) hAm (by omega) hCm
    (show v + 4 ≤ kn by omega) (show kn + 1 ≤ v + min u v by omega) hX
  have e2 := F12S.R8.S.mid_cube_digit (by omega) hd (by omega) hAm (by omega) hCm
    (show v + 4 ≤ kn' by omega) (show kn' + 1 ≤ v + min u v by omega) hX
  rw [e1, e2] at heq
  have hlen : Niceness.len (m + 1) n = u + v := by
    unfold Niceness.len; rw [hd, List.length_append, List.length_replicate, List.length_replicate]; omega
  have h1 : (m + 1) ^ (u + v - 1) ≤ n := by
    rw [← Nat.lt_digits_length_iff (by omega)]
    change u + v - 1 < Niceness.len (m + 1) n
    omega
  have a3 := PropV.len_cu_ge (by omega) (by omega : 1 ≤ u + v) h1
  obtain ⟨-, i33, -⟩ := Next.C0.word_inj (by omega : 2 ≤ m + 1) hN
  have := i33 kn kn' (by omega) (by omega) (by exact_mod_cast heq)
  rw [this]

end F12S.R15
