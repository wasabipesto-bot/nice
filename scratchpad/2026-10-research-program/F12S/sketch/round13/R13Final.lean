import R13Layer
import R12F5Two

/-!
# Round 13 design sketch, part 3: the field `c12_40` from the frozen statements (`R13Final`)

SKETCH FILE (`F12S/DESIGN-ROUND13.md` Part 3). No `sorry` of its own: `inv13`, `nec13`, `ends40` and the final
theorem `c12_40_R13 : Field40` are proved here from the statements of `R13Layer` (all `sorry` there), from the
package (`F12S.Next.c12_0_holds`), round 8's endpoint lemmas (`R8SFinal`) and round 12's `f1_E`, `f5_period`.
The builders copy these four proofs verbatim (legs A8, N3, F1, F2). A Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.

NB §1, last paragraph: if only `m − 3` can have an end of length `E`, then one of the two distinct digits has
length `< E` and the other at most `m/9 + 4` (the period of `m − 3 = 3·(3·2^i − 1)`), and
`(E − 1) + (m/9 + 4) < ⌈b/5⌉` and `2(E − 1) < ⌈b/5⌉` for `m ≥ 9·2^21`.
-/

namespace F12S.R13

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12

/-- A8 `inv13` (NB §2, assembled): NB (3) or NB (4), from A5, A6, A7 -/
theorem inv13 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) :
    (∃ (j : ℕ) (t : ℤ), 1 ≤ j ∧ j < 2 * Kgrid d ∧ |t| ≤ Bodd d ∧ (m : ℤ) ∣ (Ngrid d j : ℤ) * Z - t) ∨
      (∃ (q : ℕ) (H t : ℤ), Even q ∧ q < 4 * d * Rev d ∧ Odd H ∧ t % 4 = 2 ∧ |t| < Beven d ∧
        (q : ℤ) * Z = (m : ℤ) * H + t) := by
  obtain ⟨k₀, h, r, N, hh1, hh2, hr1, hr2, hcop, hrel, hU⟩ := freq13 hT
  rcases Nat.mod_two_eq_zero_or_one r with he | ho
  · exact Or.inr (inv_even hT hh1 hh2 hr1 hr2 he hcop hrel hU)
  · exact Or.inl (inv_odd hT hh1 hh2 hr1 ho hcop hrel hU)

/-- N3 `nec13` (NB §3, last paragraph): a tested end is in the necessary list, from A8 and N2 -/
theorem nec13 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) : Nec i d Z := by
  obtain rfl := hT.hm
  rcases inv13 hT with ⟨j, t, hj1, hj2, ht, hdvd⟩ | ⟨q, H, t, hq, hq2, hH, ht, htb, hrel⟩
  · exact Or.inl ⟨j, t, hj1, hj2, ht, hdvd⟩
  · exact Or.inr (nec_even hT hq hq2 hH ht htb hrel)

/-- `m ≥ 9·2^21` -/
theorem m_big {i : ℕ} (hi21 : 21 ≤ i) : 18874368 ≤ 9 * 2 ^ i := by
  have h2i : 2 ^ 21 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hi21
  norm_num at h2i
  omega

/-- `m − 3 = 3y` with `y = 3·2^i − 1` odd -/
theorem y_odd {i : ℕ} (hi : 1 ≤ i) : Odd (3 * 2 ^ i - 1) := by
  obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
  have h1 : 1 ≤ 2 ^ j := Nat.one_le_two_pow
  rw [Nat.odd_iff, pow_succ]
  omega

/-- F1 `ends40` (NB, the Proposal): for `21 ≤ i ≤ 57` no digit other than `m − 3` has an end of length `E`;
from N1, N1b, N3, S6 and S2 -/
theorem ends40 {i x : ℕ} (hi21 : 21 ≤ i) (hi57 : i ≤ 57) (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hx3 : x + 3 ≠ 9 * 2 ^ i) :
    ¬ (JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) := by
  intro hend
  have hmb := m_big hi21
  have hE := f1_E (9 * 2 ^ i)
  have hm2 : 2 ≤ 9 * 2 ^ i := by omega
  have hE8 : 8 ≤ E39 (9 * 2 ^ i) := by omega
  obtain ⟨d, y, hrow⟩ := end_rows13 hi21 hx1 hxm hend
  obtain ⟨ε, A, lo, hi, hT⟩ := end_tested13 hi21 hrow hx1 hxm hend
  have hn := nec13 hT
  rcases fin13 hi21 hi57 hrow hxm hn with h | h
  · exact hx3 h
  · obtain ⟨hK, hJ⟩ := ends_sound (i := i) hm2 hx1 hxm hE8 h
    rcases hend with h1 | h1
    · exact hJ h1
    · exact hK h1

/-- F2 `c12_40_R13`: the field `c12_40`. From `Next.c12_0_holds` (`u + v = L`, `K(a) ≥ u`, `J(c) ≥ v`), the
endpoint lemmas of `R8SFinal`, F1, the period of `m − 3` (round 12's `f5_period`) and the two inequalities of
lengths -/
theorem c12_40_R13 : Field40 := by
  unfold Field40 NoTwoRun
  intro i hi21 hi57 n hT
  obtain ⟨u, v, a, c, hu, hv, hac, ha0, hab, hcb, hd, hN⟩ := hT
  have hyo : Odd (3 * 2 ^ i - 1) := y_odd (by omega)
  set m := 9 * 2 ^ i with hm
  have hmb : 18874368 ≤ m := m_big hi21
  have hm2 : 2 ≤ m := by omega
  have hEd : E39 m = (111 * m + 1250 - 1) / 1250 := rfl
  have hLw : F12S.Lw (m + 1) = (m + 1 + 5 - 1) / 5 := rfl
  obtain ⟨hL, hJ, hK⟩ := F12S.Next.c12_0_holds (m + 1) n u v a c (by omega) hu hv hac ha0 hab hcb hd hN
  rw [hLw] at hL
  /- a high end of length `E`: the digit is `m − 3`, and the end is at most `m/9 + 4` -/
  have hu' : E39 m ≤ u → a + 3 = m ∧ u ≤ m / 9 + 4 := by
    intro hE
    have hE8 : 8 ≤ u := by omega
    have ham : a ≠ m := by
      rintro rfl
      exact F12S.R8.S.not_KGe_top m u (by omega) hE8 hK
    have hKE := F12S.R8.S.KGe_mono hK hE
    have h3 : a + 3 = m := by
      by_contra h3
      exact ends40 hi21 hi57 (by omega) (by omega) h3 (Or.inr hKE)
    refine ⟨h3, ?_⟩
    obtain ⟨y, rfl, hy⟩ : ∃ y, a = 3 * y ∧ Odd y := ⟨3 * 2 ^ i - 1, by omega, hyo⟩
    exact f5_period hy (Lumen.Address.high hm2 (by omega) (by omega) hE8 hK)
  /- a low end of length `E`: the same -/
  have hv' : E39 m ≤ v → c + 3 = m ∧ v ≤ m / 9 + 4 := by
    intro hE
    have hc0 : c ≠ 0 := by
      rintro rfl
      exact F12S.R8.S.not_JGe_zero m v (by omega) (by omega) hJ
    have hcm : c ≠ m := by
      rintro rfl
      exact F12S.R8.S.not_JGe_top m v (by omega) (by omega) hJ
    have hJE := F12S.R8.S.JGe_mono hJ hE
    have h3 : c + 3 = m := by
      by_contra h3
      exact ends40 hi21 hi57 (by omega) (by omega) h3 (Or.inl hJE)
    refine ⟨h3, ?_⟩
    obtain ⟨y, rfl, hy⟩ : ∃ y, c = 3 * y ∧ Odd y := ⟨3 * 2 ^ i - 1, by omega, hyo⟩
    exact f5_period hy (Lumen.Address.low hm2 (by omega) (by omega) hJ)
  /- the lengths -/
  by_cases hEu : E39 m ≤ u
  · obtain ⟨h1, h2⟩ := hu' hEu
    by_cases hEv : E39 m ≤ v
    · obtain ⟨h3, h4⟩ := hv' hEv
      omega
    · omega
  · by_cases hEv : E39 m ≤ v
    · obtain ⟨h3, h4⟩ := hv' hEv
      omega
    · omega

end F12S.R13
