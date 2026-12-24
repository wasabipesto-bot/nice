import R12Ends
import R12Local

/-!
# Round 12 design sketch, part 4: the field `c12_39` (`R12Final`)

SKETCH FILE: every `sorry` is intended (`F12S/DESIGN-ROUND12.md` Part 3, group F); `tab_split`, `no_end_12` and
the final theorem `c12_39_R12 : Field39` are proved here from the frozen statements. The text is ND §1 (the rows
and the lengths) and ND §6 (both run digits in the third row: the residues modulo 512 and the digit sum, through
`R12Local`'s `obstruction`).

Hand-over chain (design §4.2): an end of length `E` is in one of the three rows (F1) and is a `Tested` object
(F1b); the rows prime to three have no such end (F2, from C7, V4, K5); in the third row `3y³ mod 512` is in the
list `ends` (F3, from C7 and K5 at `q = 5`). A nice two-run word therefore has `a = 3A`, `c = 3C`, `A`, `C` odd,
and both lengths at least `E` (F5); its two interior segments give the list `interiors` (F4, from S1, S2, C7);
its length and digit sum give the last hypotheses of `obstruction` (F6).
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

/-- F1 `end_rows` (ND §1, the table of rows): an end of length `E` has `g ≤ 11` (`Window.g_bound`), so the digit
is `y`, `2y` (prime to three) or `3y` with `y` odd -/
theorem end_rows {i x : ℕ} (hi58 : 58 ≤ i) (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) :
    ∃ d y, Row39 d x y := by
  sorry

/-- F1b `end_tested` (ND §1 for ends): an end of length `E` in the row `d` is a `Tested` object with the end
phase (`X = x³ = d·Zrow d y`, `c₁ = 0`, `η = 1`, constant `x³/m²`), from G0, G1, G2 -/
theorem end_tested {i d x y : ℕ} (hi58 : 58 ≤ i) (hrow : Row39 d x y) (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) :
    ∃ (ε A lo hi : ℤ), Tested i (9 * 2 ^ i) d ((x : ℤ) ^ 3) (Zrow d y) x ε A 0 1
      ((((x : ℤ) ^ 3 : ℤ) : ℝ) / ((9 * 2 ^ i : ℕ) : ℝ) ^ 2) lo hi := by
  sorry

/-- the list of a row prime to three splits into the rational cubes and the rest -/
theorem tab_split {d : ℕ} (hd : d ≠ 9) {p : ℕ × ℕ} (hp : p ∈ Tab d) : p ∈ CubeTab d ∨ p ∈ NonCube d := by
  by_cases h : p ∈ CubeTab d
  · exact Or.inl h
  · refine Or.inr ?_
    unfold NonCube
    rw [if_neg hd]
    exact List.mem_filter.mpr ⟨hp, decide_eq_true h⟩

/-- F2 `no_end_12` (ND §§3–5 for the rows prime to three): no end of length `E`. Proved here from F1b, C7, V4,
K5 -/
theorem no_end_12 {i d x y : ℕ} (hi58 : 58 ≤ i) (hrow : Row39 d x y) (hd : d = 1 ∨ d = 8) (hx1 : 1 ≤ x)
    (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) : False := by
  obtain ⟨ε, A, lo, hi, hT⟩ := end_tested hi58 hrow hx1 hxm hend
  obtain ⟨q, H, t, hrel, hco, hmem⟩ := pairs hT (fun _ => ⟨rfl, rfl, rfl⟩)
  have hd9 : d ≠ 9 := by rcases hd with h | h <;> omega
  rcases tab_split hd9 hmem with hc | hn
  · exact cube_end hi58 hrow hd hx1 hxm hend hrel hco hc
  · exact count_end hi58 hrow hx1 hxm hend hrel hco hn

/-- F3 `end_row3` (ND §6, the end test): an end of length `E` of `x = 3y` has `3y³ mod 512` in the list `ends`
(`±t/q`, `t ∈ {3, 9}`, `q ∈ {1, 3, 7}`); from F1b, C7 (`Tab 9`), K5 (`q = 5`) and `512 | m` -/
theorem end_row3 {i x y : ℕ} (hi58 : 58 ≤ i) (hrow : Row39 9 x y) (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) :
    (3 * (y : ℤ) ^ 3) % 512 ∈ Lumen.NineDyadic.ends := by
  sorry

/-- F4 `interior` (ND §6, the two interior tests): `Z₇ = 3A²(3C − 2A)` and `Z₁ = 3C²(3A − 2C)` are in the list
`interiors` modulo 512 (`±t/q`, `t ∈ {3, 9}`, `q ∈ {1, 3, 5, 7}`); from S2, S1 and C7 with `d = 9` -/
theorem interior {i n u v A C : ℕ} (hi58 : 58 ≤ i) (hA : Odd A) (hC : Odd C) (hAC : A ≠ C)
    (hAm : 3 * A < 9 * 2 ^ i) (hCm : 3 * C < 9 * 2 ^ i)
    (hd : Nat.digits (9 * 2 ^ i + 1) n = List.replicate v (3 * C) ++ List.replicate u (3 * A))
    (hN : Niceness.Nice (9 * 2 ^ i + 1) n)
    (hEu : E39 (9 * 2 ^ i) ≤ u) (hEv : E39 (9 * 2 ^ i) ≤ v) :
    Lumen.NineDyadic.middle (A : ℤ) (C : ℤ) % 512 ∈ Lumen.NineDyadic.interiors ∧
      Lumen.NineDyadic.middle (C : ℤ) (A : ℤ) % 512 ∈ Lumen.NineDyadic.interiors := by
  sorry

/-- F5 `two_run_data` (ND §1, the lengths): a nice two-run word of base `9·2^i + 1` has both digits in the third
row and both lengths at least `E`; from `Next.c12_0_holds`, the endpoint lemmas of `R8SFinal`, F1, F2,
`Window.period` (an end in the third row is at most `m/9 + 4`) and `.0888m + m/9 + 4 < m/5` -/
theorem two_run_data {i n u v a c : ℕ} (hi58 : 58 ≤ i) (hu : 1 ≤ u) (hv : 1 ≤ v) (hac : a ≠ c) (ha0 : a ≠ 0)
    (hab : a < 9 * 2 ^ i + 1) (hcb : c < 9 * 2 ^ i + 1)
    (hd : Nat.digits (9 * 2 ^ i + 1) n = List.replicate v c ++ List.replicate u a)
    (hN : Niceness.Nice (9 * 2 ^ i + 1) n) :
    ∃ A C : ℕ, a = 3 * A ∧ c = 3 * C ∧ Odd A ∧ Odd C ∧ 3 * A < 9 * 2 ^ i ∧ 3 * C < 9 * 2 ^ i ∧
      E39 (9 * 2 ^ i) ≤ u ∧ E39 (9 * 2 ^ i) ≤ v ∧
      KGe (9 * 2 ^ i + 1) (3 * A) (E39 (9 * 2 ^ i)) ∧ JGe (9 * 2 ^ i + 1) (3 * C) (E39 (9 * 2 ^ i)) := by
  sorry

/-- F6 `digit_sum` (ND §6, last paragraph): `5L − m ∈ {1, 2, 3, 4}`, `n ≡ 3(Au + Cv)` and `512 | n²(n + 1)`
(`b ≡ 1 (mod 512)`; `PropV.nice_sum`) -/
theorem digit_sum {i n u v A C : ℕ} (hi58 : 58 ≤ i) (hu : 1 ≤ u) (hv : 1 ≤ v) (hA : Odd A) (hAC : A ≠ C)
    (hAm : 3 * A < 9 * 2 ^ i) (hCm : 3 * C < 9 * 2 ^ i)
    (hd : Nat.digits (9 * 2 ^ i + 1) n = List.replicate v (3 * C) ++ List.replicate u (3 * A))
    (hN : Niceness.Nice (9 * 2 ^ i + 1) n) :
    1 ≤ 5 * ((u : ℤ) + (v : ℤ)) - ((9 * 2 ^ i : ℕ) : ℤ) ∧
      5 * ((u : ℤ) + (v : ℤ)) - ((9 * 2 ^ i : ℕ) : ℤ) ≤ 4 ∧
      (n : ℤ) ≡ 3 * ((A : ℤ) * (u : ℤ) + (C : ℤ) * (v : ℤ)) [ZMOD 512] ∧
      (512 : ℤ) ∣ (n : ℤ) ^ 2 * ((n : ℤ) + 1) := by
  sorry

/-- F7 `c12_39_R12`: the field `c12_39`. Proved here from F5, F3, F4, F6 and the contributed `obstruction` -/
theorem c12_39_R12 : Field39 := by
  unfold Field39 NoTwoRun
  intro i hi58 n hT
  obtain ⟨u, v, a, c, hu, hv, hac, ha0, hab, hcb, hd, hN⟩ := hT
  obtain ⟨A, C, rfl, rfl, hA, hC, hAm, hCm, hEu, hEv, hK, hJ⟩ :=
    two_run_data hi58 hu hv hac ha0 hab hcb hd hN
  have hAC : A ≠ C := fun h => hac (by rw [h])
  have hA1 : 1 ≤ 3 * A := by omega
  have hC1 : 1 ≤ 3 * C := by
    obtain ⟨k, hk⟩ := hC
    omega
  have hea := end_row3 hi58 (x := 3 * A) (y := A) ⟨hA, Or.inr (Or.inr ⟨rfl, rfl⟩)⟩ hA1 hAm (Or.inr hK)
  have hec := end_row3 hi58 (x := 3 * C) (y := C) ⟨hC, Or.inr (Or.inr ⟨rfl, rfl⟩)⟩ hC1 hCm (Or.inl hJ)
  obtain ⟨h7, h1⟩ := interior hi58 hA hC hAC hAm hCm hd hN hEu hEv
  obtain ⟨hl, hr, hn, hdv⟩ := digit_sum hi58 hu hv hA hAC hAm hCm hd hN
  have hm512 : (512 : ℤ) ∣ ((9 * 2 ^ i : ℕ) : ℤ) := by
    obtain ⟨j, rfl⟩ : ∃ j, i = 9 + j := ⟨i - 9, by omega⟩
    exact ⟨((9 * 2 ^ j : ℕ) : ℤ), by push_cast; ring⟩
  exact Lumen.NineDyadic.obstruction hm512 hl hr hn hdv hea hec h7 h1

end F12S.R12
