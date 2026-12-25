import R15F1Tested
import R15C7Pairs
import R15K5End
import R15V1Shape
import R15V2Arc
import R15V3Hit
import R15W0Digits
import R15W1Three
import R15W2MThree
import R15F3Short
import R15F4Int
import R15Local
import R14N1Rows
import R12F5Two
import R15Defs

/-!
# Round 15, leg F (`R15F8Half`): the half `Half41b` of the field `c12_41` from the frozen statements

FROZEN FILE (`F12S/DESIGN-ROUND15.md` Part 3). No placeholder of its own: `cube_end41` (V4), `no_end_12_41` (F2),
`cube3_end41` (W3), `no_end3_41` (F2′) and the final theorem `c12_41b_legs : Half41b` are proved here from the
statements of the leg modules, from the package (`F12S.Next.c12_0_holds`), round 8's endpoint lemmas (`R8SFinal`),
round 14's `end_rows41` and the contributed `Lumen.ThreeDyadic.diagonal` (`R15Local`). The builder of the final
chain copies this file verbatim and recompiles it when every leg is DONE. Part of a Lean check of the assembly of
a written proof from named hypotheses, not a Lean proof of conjecture 12.

TD, the two thresholds (preamble, §5 last paragraph, §8 first sentence): no end of the rows prime to three
reaches `E` (§§5–7.1), no end of the third row reaches `E′` (§§5, 6, 7.2). With `u + v = L` and `E + E′ ≤ L + 1`
a run shorter than `E` forces the other to reach `E′`, which nothing does; so both runs reach `E`, both digits
are in the third row, and TD §8 (the four signed conditions modulo `2^i`) makes them equal.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- `m ≥ 3·2^58` -/
theorem m_big41 {i : ℕ} (hi58 : 58 ≤ i) : 864691128455135232 ≤ 3 * 2 ^ i := by
  have h2i : 2 ^ 58 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hi58
  norm_num at h2i
  omega

/-- `E ≤ E′`, for every `m` -/
theorem e41_le (m : ℕ) : E41 m ≤ E41' m := by
  have hEd : E41 m = (84 * m + 1000 - 1) / 1000 := rfl
  have hEd' : E41' m = (116 * m + 1000 - 1) / 1000 := rfl
  omega

/-- V4 `cube_end41` (TD §7.1, conclusion): an end of length `E` in a row prime to three has no relation with
`(q, |t|)` in `CubeTab41 d`. From V1, V2, V3 -/
theorem cube_end41 {i d x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row41 d x y) (hd : d = 1 ∨ d = 8)
    (hx1 : 1 ≤ x) (hxm : x < 3 * 2 ^ i)
    (hend : JGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i)))
    (hrel : (q : ℤ) * Zrow41 d y = ((3 * 2 ^ i : ℕ) : ℤ) * H + t) (hco : Int.gcd H q = 1)
    (hmem : (q, t.natAbs) ∈ CubeTab41 d) : False := by
  obtain ⟨h, e, hsh, hx⟩ := cube_shape41 hi58 hrow hd hx1 hxm hrel hco hmem
  rcases hend with hJ | hK
  · obtain ⟨κ16, k₀, a₀, c₀, mv, hok⟩ := arc_all41 (side := -1) hi58 hsh (Or.inr rfl)
    exact arc_hit41 hi58 hsh hx hx1 hxm hok (Or.inr ⟨rfl, hJ⟩)
  · obtain ⟨κ16, k₀, a₀, c₀, mv, hok⟩ := arc_all41 (side := 1) hi58 hsh (Or.inl rfl)
    exact arc_hit41 hi58 hsh hx hx1 hxm hok (Or.inl ⟨rfl, hK⟩)

/-- the list of a row prime to three splits into the rational cubes and the rest -/
theorem tab_split41 {d : ℕ} (hd : d ≠ 3) {p : ℕ × ℕ} (hp : p ∈ Tab41 d) :
    p ∈ CubeTab41 d ∨ p ∈ NonCube41 d := by
  by_cases h : p ∈ CubeTab41 d
  · exact Or.inl h
  · refine Or.inr ?_
    unfold NonCube41
    rw [if_neg hd]
    exact List.mem_filter.mpr ⟨hp, decide_eq_true h⟩

/-- F2 `no_end_12_41` (TD §§5–7.1 for the rows prime to three): no end of length `E`. From F1b, C7, V4, K5 -/
theorem no_end_12_41 {i d x y : ℕ} (hi58 : 58 ≤ i) (hrow : Row41 d x y) (hd : d = 1 ∨ d = 8) (hx1 : 1 ≤ x)
    (hxm : x < 3 * 2 ^ i)
    (hend : JGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i))) : False := by
  obtain ⟨ε, A, lo, hi, hT⟩ := end_tested41 hi58 hrow hx1 hxm hend
  obtain ⟨q, H, t, hrel, hco, hmem⟩ := pairs41 hT (fun _ => ⟨rfl, rfl, rfl⟩)
  have hd3 : d ≠ 3 := by rcases hd with h | h <;> omega
  have hE0 : E0c d (3 * 2 ^ i) = E41 (3 * 2 ^ i) := by unfold E0c; rw [if_neg hd3]
  rcases tab_split41 hd3 hmem with hc | hn
  · exact cube_end41 hi58 hrow hd hx1 hxm hend hrel hco hc
  · exact count_end41 hi58 hrow hx1 hxm (by rw [hE0]; exact hend) hrel hco hn

/-- W3 `cube3_end41` (TD §7.2): an end of length `E` in the third row has no relation with `q = 1`, `|t| = 9`.
From W0 (the digit is `3` or `m − 3`), W1 and W2. NEW in round 15 -/
theorem cube3_end41 {i x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row41 3 x y) (hx1 : 1 ≤ x)
    (hxm : x < 3 * 2 ^ i)
    (hend : JGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i)))
    (hrel : (q : ℤ) * Zrow41 3 y = ((3 * 2 ^ i : ℕ) : ℤ) * H + t) (hq : q = 1) (ht : t.natAbs = 9) :
    False := by
  have hmb := m_big41 hi58
  have hEd : E41 (3 * 2 ^ i) = (84 * (3 * 2 ^ i) + 1000 - 1) / 1000 := rfl
  have hE : 11 ≤ E41 (3 * 2 ^ i) := by omega
  rcases cube3_digits41 hi58 hrow hx1 hxm hrel hq ht with h3 | h3
  · rw [h3] at hend
    rcases hend with hJ | hK
    · exact (three_end41 (by omega) hE).2 hJ
    · exact (three_end41 (by omega) hE).1 hK
  · rw [h3] at hend
    rcases hend with hJ | hK
    · exact (mthree_end41 hi58).2 hJ
    · exact (mthree_end41 hi58).1 hK

/-- F2′ `no_end3_41` (TD §§5, 6, 7.2 for the third row): no end of length `E′`. From F1b and C7 at the length
`E`, K5 at the length `E′` for the pairs `(1, 3)`, `(3, 3)`, and W3 for the pair `(1, 9)`. NEW in round 15 -/
theorem no_end3_41 {i x y : ℕ} (hi58 : 58 ≤ i) (hrow : Row41 3 x y) (hx1 : 1 ≤ x) (hxm : x < 3 * 2 ^ i)
    (hend : JGe (3 * 2 ^ i + 1) x (E41' (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E41' (3 * 2 ^ i))) : False := by
  have hEE := e41_le (3 * 2 ^ i)
  have hendE : JGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i)) :=
    hend.imp (fun h => F12S.R8.S.JGe_mono h hEE) (fun h => F12S.R8.S.KGe_mono h hEE)
  obtain ⟨ε, A, lo, hi, hT⟩ := end_tested41 hi58 hrow hx1 hxm hendE
  obtain ⟨q, H, t, hrel, hco, hmem⟩ := pairs41 hT (fun h => absurd h (by decide))
  have hE0 : E0c 3 (3 * 2 ^ i) = E41' (3 * 2 ^ i) := by unfold E0c; rw [if_pos rfl]
  have hcases : (q, t.natAbs) ∈ NonCube41 3 ∨ (q = 1 ∧ t.natAbs = 9) := by
    simp [Tab41] at hmem
    rcases hmem with ⟨hq, h⟩ | ⟨hq, h⟩ | ⟨hq, h⟩
    · left; rw [hq, h]; decide
    · right; exact ⟨hq, h⟩
    · left; rw [hq, h]; decide
  rcases hcases with hn | ⟨hq, ht⟩
  · exact count_end41 hi58 hrow hx1 hxm (by rw [hE0]; exact hend) hrel hco hn
  · exact cube3_end41 hi58 hrow hx1 hxm hendE hrel hq ht

/-- F9 `c12_41b_legs`: the half `i ≥ 58` of the field `c12_41`. From `Next.c12_0_holds` (`u + v = L`,
`K(a) ≥ u`, `J(c) ≥ v`), the endpoint lemmas of `R8SFinal`, round 14's `end_rows41`, F2, F2′, F3, F4 and the
contributed `Lumen.ThreeDyadic.diagonal` -/
theorem c12_41b_legs : Half41b := by
  unfold Half41b NoTwoRun
  intro i hi58 n hT
  obtain ⟨u, v, a, c, hu, hv, hac, ha0, hab, hcb, hd, hN⟩ := hT
  set m := 3 * 2 ^ i with hm
  have hmb : 864691128455135232 ≤ m := m_big41 hi58
  have hi23 : 23 ≤ i := by omega
  have hEd : E41 m = (84 * m + 1000 - 1) / 1000 := rfl
  have hEd' : E41' m = (116 * m + 1000 - 1) / 1000 := rfl
  have hLw : F12S.Lw (m + 1) = (m + 1 + 5 - 1) / 5 := rfl
  obtain ⟨hL, hJ, hK⟩ := F12S.Next.c12_0_holds (m + 1) n u v a c (by omega) hu hv hac ha0 hab hcb hd hN
  rw [hLw] at hL
  /- TD §8, first sentence: `u + v = L` and `E + E′ ≤ L + 1`, so a run shorter than `E` leaves the other at
  least `E′`. Stated here, before `hu'` and `hv'` enter the context: `omega` must not split on them (their
  conclusions hold an existential) -/
  have hlen1 : E41 m ≤ u → ¬ E41 m ≤ v → E41' m ≤ u := by
    intro h1 h2
    omega
  have hlen2 : ¬ E41 m ≤ u → E41' m ≤ v ∧ E41 m ≤ v := by
    intro h1
    omega
  /- a high end of length `E`: the digit is in the third row and has no high end of length `E′` -/
  have hu' : E41 m ≤ u → (∃ A, a = 3 * A ∧ Odd A) ∧ a < m ∧ ¬ KGe (m + 1) a (E41' m) := by
    intro hE
    have hu8 : 8 ≤ u := by omega
    have ham : a ≠ m := by
      rintro rfl
      exact F12S.R8.S.not_KGe_top m u (by omega) hu8 hK
    have ha1 : 1 ≤ a := by omega
    have halt : a < m := by omega
    have hKE := F12S.R8.S.KGe_mono hK hE
    obtain ⟨d, y, hy, h1 | h8 | h3⟩ := end_rows41 hi23 (x := a) ha1 halt (Or.inr hKE)
    · exact (no_end_12_41 hi58 ⟨hy, Or.inl h1⟩ (Or.inl h1.1) ha1 halt (Or.inr hKE)).elim
    · exact (no_end_12_41 hi58 ⟨hy, Or.inr (Or.inl h8)⟩ (Or.inr h8.1) ha1 halt (Or.inr hKE)).elim
    · obtain ⟨rfl, hay⟩ := h3
      exact ⟨⟨y, hay, hy⟩, halt,
        fun hK' => no_end3_41 hi58 ⟨hy, Or.inr (Or.inr ⟨rfl, hay⟩)⟩ ha1 halt (Or.inr hK')⟩
  /- a low end of length `E`: the same on the low side -/
  have hv' : E41 m ≤ v → (∃ C, c = 3 * C ∧ Odd C) ∧ c < m ∧ ¬ JGe (m + 1) c (E41' m) := by
    intro hE
    have hc0 : c ≠ 0 := by
      rintro rfl
      exact F12S.R8.S.not_JGe_zero m v (by omega) (by omega) hJ
    have hcm : c ≠ m := by
      rintro rfl
      exact F12S.R8.S.not_JGe_top m v (by omega) (by omega) hJ
    have hc1 : 1 ≤ c := by omega
    have hclt : c < m := by omega
    have hJE := F12S.R8.S.JGe_mono hJ hE
    obtain ⟨d, y, hy, h1 | h8 | h3⟩ := end_rows41 hi23 (x := c) hc1 hclt (Or.inl hJE)
    · exact (no_end_12_41 hi58 ⟨hy, Or.inl h1⟩ (Or.inl h1.1) hc1 hclt (Or.inl hJE)).elim
    · exact (no_end_12_41 hi58 ⟨hy, Or.inr (Or.inl h8)⟩ (Or.inr h8.1) hc1 hclt (Or.inl hJE)).elim
    · obtain ⟨rfl, hcy⟩ := h3
      exact ⟨⟨y, hcy, hy⟩, hclt,
        fun hJ' => no_end3_41 hi58 ⟨hy, Or.inr (Or.inr ⟨rfl, hcy⟩)⟩ hc1 hclt (Or.inl hJ')⟩
  /- the lengths: `u + v = L` and `E + E′ ≤ L + 1` -/
  by_cases hEu : E41 m ≤ u
  · by_cases hEv : E41 m ≤ v
    · /- both runs reach `E`: TD §8 -/
      obtain ⟨⟨A, rfl, hA⟩, hAm, -⟩ := hu' hEu
      obtain ⟨⟨C, rfl, hC⟩, hCm, -⟩ := hv' hEv
      have hAC : A ≠ C := fun h => hac (by rw [h])
      have hKE := F12S.R8.S.KGe_mono hK hEu
      have hJE := F12S.R8.S.JGe_mono hJ hEv
      have hA1 : 1 ≤ 3 * A := by
        obtain ⟨k, hk⟩ := hA
        omega
      have hC1 : 1 ≤ 3 * C := by
        obtain ⟨k, hk⟩ := hC
        omega
      have hea := end_short41 hi58 (x := 3 * A) (y := A) ⟨hA, Or.inr (Or.inr ⟨rfl, rfl⟩)⟩ hA1 hAm
        (Or.inr hKE)
      have hec := end_short41 hi58 (x := 3 * C) (y := C) ⟨hC, Or.inr (Or.inr ⟨rfl, rfl⟩)⟩ hC1 hCm
        (Or.inl hJE)
      obtain ⟨h7, h1⟩ := interior41 hi58 hA hC hAC hAm hCm hd hN hEu hEv
      have hAi : (A : ℤ) < 2 ^ i := by
        have h : A < 2 ^ i := by omega
        exact_mod_cast h
      have hCi : (C : ℤ) < 2 ^ i := by
        have h : C < 2 ^ i := by omega
        exact_mod_cast h
      have hA0 : (0 : ℤ) < (A : ℤ) := by
        have h : 0 < A := by omega
        exact_mod_cast h
      have hC0 : (0 : ℤ) < (C : ℤ) := by
        have h : 0 < C := by omega
        exact_mod_cast h
      have oa : (A : ℤ) % 2 = 1 := by
        obtain ⟨k, hk⟩ := hA
        omega
      have oc : (C : ℤ) % 2 = 1 := by
        obtain ⟨k, hk⟩ := hC
        omega
      have key := Lumen.ThreeDyadic.diagonal (i := i) (by omega) ⟨hA0, hAi⟩ ⟨hC0, hCi⟩ oa oc hea hec h7 h1
      exact hAC (by exact_mod_cast key)
    · exact (hu' hEu).2.2 (F12S.R8.S.KGe_mono hK (hlen1 hEu hEv))
  · obtain ⟨h1, h2⟩ := hlen2 hEu
    exact (hv' h2).2.2 (F12S.R8.S.JGe_mono hJ h1)

end F12S.R15
