import R14A5Freq
import R14A6Odd
import R14A7Even
import R14N1Rows
import R14N2Nec
import R14S2Ends
import R14Fin
import R12F5Two

/-!
# Round 14, leg F (`R14F1Field`): the half `Half41a` of the field `c12_41` from the frozen statements

FROZEN FILE (`F12S/DESIGN-ROUND14.md` Part 3). No `sorry` of its own: `inv14`, `nec14`, `ends41` and the final
theorem `c12_41a_R14 : Half41a` are proved here from the statements of the leg modules, from the package
(`F12S.Next.c12_0_holds`) and round 8's endpoint lemmas (`R8SFinal`). The builder of leg F copies this file
verbatim and recompiles it when every leg is DONE. Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.

TD §4.3, last paragraph, and TD §1 ("either run shorter than E would force the other to reach E′"): with
`u + v = L` and `E + E′ ≤ L + 1`, a run shorter than `E` forces the other to reach `E′`, which no digit of the
necessary list does; and two runs of length `E` belong to a retained high end and a retained low end, hence to
the same digit, against `a ≠ c`.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- A8 `inv14` (TD §3 with the Claim of §4.1): TD (5) or the even alternative, from A5, A6, A7 -/
theorem inv14 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst14 i m d X Z x ε A c₀ lo hi) :
    (∃ (j : ℕ) (t : ℤ), 1 ≤ j ∧ j < 2 * Kg14 d ∧ |t| ≤ Bodd14 d ∧ (m : ℤ) ∣ (Ng14 d j : ℤ) * Z - t) ∨
      (∃ (q : ℕ) (H t : ℤ), Even q ∧ q < 4 * d * Rev14 d ∧ Odd H ∧ t % 4 = 2 ∧ |t| < Beven14 d ∧
        (q : ℤ) * Z = (m : ℤ) * H + t) := by
  obtain ⟨k₀, h, r, N, hh1, hh2, hr1, hr2, hcop, hrel, hU⟩ := freq14 hT
  rcases Nat.mod_two_eq_zero_or_one r with he | ho
  · exact Or.inr (inv_even14 hT hh1 hh2 hr1 hr2 he hcop hrel hU)
  · exact Or.inl (inv_odd14 hT hh1 hh2 hr1 ho hcop hrel hU)

/-- N3 `nec14` (TD §4.2, last paragraph): a tested end is in the necessary list, from A8 and N2 -/
theorem nec14 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst14 i m d X Z x ε A c₀ lo hi) : Nec14 i d Z := by
  obtain rfl := hT.hm
  rcases inv14 hT with ⟨j, t, hj1, hj2, ht, hdvd⟩ | ⟨q, H, t, hq, hq2, hH, ht, htb, hrel⟩
  · exact Or.inl ⟨j, t, hj1, hj2, ht, hdvd⟩
  · exact Or.inr (nec_even14 hT hq hq2 hH ht htb hrel)

/-- `m ≥ 3·2^23` -/
theorem m_big14 {i : ℕ} (hi23 : 23 ≤ i) : 25165824 ≤ 3 * 2 ^ i := by
  have h2i : 2 ^ 23 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hi23
  norm_num at h2i
  omega

/-- TD §1, "either run shorter than E would force the other to reach E′": `E + E′ ≤ L + 1`, for every `m`
(`chain14.py`, C). Not used below (the final proof has it as an `omega` step); stated for round 15 -/
theorem len41 (m : ℕ) : E41 m + E41' m ≤ F12S.Lw (m + 1) + 1 := by
  have hEd : E41 m = (84 * m + 1000 - 1) / 1000 := rfl
  have hEd' : E41' m = (116 * m + 1000 - 1) / 1000 := rfl
  have hLw : F12S.Lw (m + 1) = (m + 1 + 5 - 1) / 5 := rfl
  omega

/-- F1 `ends41` (TD §4): for `23 ≤ i ≤ 57` a digit with an end of length `E` passes the checker; from N1, N1b,
N3 and S6 -/
theorem ends41 {i x : ℕ} (hi23 : 23 ≤ i) (hi57 : i ≤ 57) (hx1 : 1 ≤ x) (hxm : x < 3 * 2 ^ i)
    (hend : JGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i))) :
    R14K.endsOK i (3 * 2 ^ i) x = true := by
  obtain ⟨d, y, hrow⟩ := end_rows41 hi23 hx1 hxm hend
  obtain ⟨ε, A, lo, hi, hT⟩ := end_tested14 hi23 hrow hx1 hxm hend
  exact fin14 hi23 hi57 hrow hxm (nec14 hT)

/-- F2 `c12_41a_R14`: the half `23 ≤ i ≤ 57` of the field `c12_41`. From `Next.c12_0_holds` (`u + v = L`,
`K(a) ≥ u`, `J(c) ≥ v`), the endpoint lemmas of `R8SFinal`, F1, S2, S2b and the inequality `E + E′ ≤ L + 1` -/
theorem c12_41a_R14 : Half41a := by
  unfold Half41a NoTwoRun
  intro i hi23 hi57 n hT
  obtain ⟨u, v, a, c, hu, hv, hac, ha0, hab, hcb, hd, hN⟩ := hT
  set m := 3 * 2 ^ i with hm
  have hmb : 25165824 ≤ m := m_big14 hi23
  have hm2 : 2 ≤ m := by omega
  have hEd : E41 m = (84 * m + 1000 - 1) / 1000 := rfl
  have hEd' : E41' m = (116 * m + 1000 - 1) / 1000 := rfl
  have hLw : F12S.Lw (m + 1) = (m + 1 + 5 - 1) / 5 := rfl
  have hE8 : 8 ≤ E41 m := by omega
  have hEE : E41 m ≤ E41' m := by omega
  obtain ⟨hL, hJ, hK⟩ := F12S.Next.c12_0_holds (m + 1) n u v a c (by omega) hu hv hac ha0 hab hcb hd hN
  rw [hLw] at hL
  /- a high end of length `E`: the digit is retained on the high side and has no high end of length `E′` -/
  have hu' : E41 m ≤ u → Ret14 i a 1 ∧ ¬ KGe (m + 1) a (E41' m) := by
    intro hE
    have hu8 : 8 ≤ u := by omega
    have ham : a ≠ m := by
      rintro rfl
      exact F12S.R8.S.not_KGe_top m u (by omega) hu8 hK
    have hKE := F12S.R8.S.KGe_mono hK hE
    have hok := ends41 hi23 hi57 (x := a) (by omega) (by omega) (Or.inr hKE)
    rcases (ends_sound14 hm2 (by omega) (by omega) hE8 hEE hok).1 with h | h
    · exact absurd hKE h
    · exact h
  /- a low end of length `E`: the same on the low side -/
  have hv' : E41 m ≤ v → Ret14 i c 0 ∧ ¬ JGe (m + 1) c (E41' m) := by
    intro hE
    have hc0 : c ≠ 0 := by
      rintro rfl
      exact F12S.R8.S.not_JGe_zero m v (by omega) (by omega) hJ
    have hcm : c ≠ m := by
      rintro rfl
      exact F12S.R8.S.not_JGe_top m v (by omega) (by omega) hJ
    have hJE := F12S.R8.S.JGe_mono hJ hE
    have hok := ends41 hi23 hi57 (x := c) (by omega) (by omega) (Or.inl hJE)
    rcases (ends_sound14 hm2 (by omega) (by omega) hE8 hEE hok).2 with h | h
    · exact absurd hJE h
    · exact h
  /- the lengths: `u + v = L` and `E + E′ ≤ L + 1` -/
  by_cases hEu : E41 m ≤ u
  · by_cases hEv : E41 m ≤ v
    · exact hac (ret_prod14 (hu' hEu).1 (hv' hEv).1)
    · have h1 : E41' m ≤ u := by omega
      exact (hu' hEu).2 (F12S.R8.S.KGe_mono hK h1)
  · have h1 : E41' m ≤ v := by omega
    have h2 : E41 m ≤ v := by omega
    exact (hv' h2).2 (F12S.R8.S.JGe_mono hJ h1)

end F12S.R14
