import R7Resid9
import R7Check69M9SoundJ
import R7Ledger
import R7Data9Eq

/-!
# Round 7, leg C-R7 (builder C): `rows9_ok` — the five rows at `M = 10⁹` pass `Row.OKM M9`

In the form `ledger63_of_parts` takes for `hrows9_ok` (and `h9`), with `rs9 = [row9_1, …, row9_5]` (builder F's
encoded rows). The shared data `pp9`, `cls9` are builder D's `pp69`, `cls69` (F's `R7Data9`, identical content),
so `PPFacts` (B) and the class certificate (C) of round 6 apply.
-/

namespace F12S.R7

open F12S F12S.R6 F12S.R6.C69 F12S.R7.C9

set_option maxRecDepth 100000

/-- builder F's five encoded rows at `10⁹` -/
def rs9 : List C69.Row69 := [row9_1, row9_2, row9_3, row9_4, row9_5]

theorem pp9_facts : PPFacts pp9 := pp9_eq ▸ pp69_facts
theorem cls9_cert : ClsCert pp9 cls9 := pp9_eq ▸ cls9_eq ▸ cls69_cert

theorem rowsOf_rs9 : rowsOf pp9 rs9 = rows9 := rfl

/-- `hrows9_ok` of `ledger63_of_parts` -/
theorem rows9_ok : ∀ e ∈ rowsOf pp9 rs9, Row.OKM M9 e.1 e.2 := by
  have hM : 16000000 ≤ Mc9 := by unfold Mc9; omega
  intro e he
  simp only [rowsOf, rs9, List.map_cons, List.map_nil, List.mem_cons, List.not_mem_nil, or_false] at he
  rw [← Mc9_eq]
  rcases he with rfl | rfl | rfl | rfl | rfl
  · exact row_okM_of_check Mc9 hM pp9 sq9 sq64_9 cls9 _ _ _ pp9_facts cls9_cert sq9_ok sq64_9_ok
      tab9_51_200_44997_1000000_ok tab9_1_4_1_8_ok row9_1_ok
  · exact row_okM_of_check Mc9 hM pp9 sq9 sq64_9 cls9 _ _ _ pp9_facts cls9_cert sq9_ok sq64_9_ok
      tab9_13_50_34999_250000_ok tab9_19_250_7_125_ok row9_2_ok
  · exact row_okM_of_check Mc9 hM pp9 sq9 sq64_9 cls9 _ _ _ pp9_facts cls9_cert sq9_ok sq64_9_ok
      tab9_17_50_14999_250000_ok tab9_3_25_3_100_ok row9_3_ok
  · exact row_okM_of_check Mc9 hM pp9 sq9 sq64_9 cls9 _ _ _ pp9_facts cls9_cert sq9_ok sq64_9_ok
      tab9_117_200_314991_1000000_ok tab9_4_25_1_25_ok row9_4_ok
  · exact row_okM_of_check Mc9 hM pp9 sq9 sq64_9 cls9 _ _ _ pp9_facts cls9_cert sq9_ok sq64_9_ok
      tab9_153_200_134991_1000000_ok tab9_4_25_1_25_ok row9_5_ok

/-- `hresid9` of `ledger63_of_parts` -/
theorem resid9_rs9 : Resid9 (rowsOf pp9 rs9) := by rw [rowsOf_rs9]; exact resid9_holds

/-- `h9` of `ledger63_of_parts` -/
theorem h9_rs9 : LC9.cover63B LC.lines69E C9.lines9E (rs9.map LC.survData) = true := by decide +kernel

#print axioms rows9_ok
#print axioms resid9_rs9
#print axioms h9_rs9

end F12S.R7
