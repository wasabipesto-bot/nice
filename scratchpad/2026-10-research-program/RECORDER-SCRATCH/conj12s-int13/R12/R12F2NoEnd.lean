import R12F1Rows
import R12C7Pairs
import R12K5End
import R12V1Shape
import R12V2Arc
import R12V3Hit

/-!
# Round 12, leg L26 (`R12F2NoEnd`): V4 `cube_end`, `tab_split`, F2 `no_end_12`, builder 4

The three proofs of the sketch, verbatim: `cube_end` (`F12S/sketch/round12/R12Ends.lean`, lines 125 to 137) and
`tab_split`, `no_end_12` (`F12S/sketch/round12/R12Final.lean`, lines 38 to 57).
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

/-- V4 `cube_end` (ND §5, conclusion): an end of length `E` in a row prime to three has no relation with
`(q, |t|)` in `CubeTab d`. Proved here from V1, V2, V3 -/
theorem cube_end {i d x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row39 d x y) (hd : d = 1 ∨ d = 8)
    (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)))
    (hrel : (q : ℤ) * Zrow d y = ((9 * 2 ^ i : ℕ) : ℤ) * H + t) (hco : Int.gcd H q = 1)
    (hmem : (q, t.natAbs) ∈ CubeTab d) : False := by
  obtain ⟨h, e, hsh, hx⟩ := cube_shape hi58 hrow hd hx1 hxm hrel hco hmem
  rcases hend with hJ | hK
  · obtain ⟨κ16, k₀, a₀, c₀, mv, hok⟩ := arc_all (side := -1) hi58 hsh (Or.inr rfl)
    exact arc_hit hi58 hsh hx hx1 hxm hok (Or.inr ⟨rfl, hJ⟩)
  · obtain ⟨κ16, k₀, a₀, c₀, mv, hok⟩ := arc_all (side := 1) hi58 hsh (Or.inl rfl)
    exact arc_hit hi58 hsh hx hx1 hxm hok (Or.inl ⟨rfl, hK⟩)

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

end F12S.R12
