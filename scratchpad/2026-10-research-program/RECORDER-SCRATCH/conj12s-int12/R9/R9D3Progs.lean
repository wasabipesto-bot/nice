import R9D3CheckSound
import R9D3Rows
import R9D3Tab_0
import R9D3Tab_1
import R9D3Tab_2
import R9D3Tab_3
import R8SDataOK

/-!
# Round 9, leg L10 (builder I): `progs_ok` and `progs_all` for the eight tests of TL §4 (`progs62`)
-/

namespace F12S.R9.P62

open F12S.R8.S.C55

theorem l10_tabs_ok : ∀ e ∈ progs62c, tab55OK e.2.1 = true ∧ tab55OK e.2.2 = true := by
  intro e he
  simp only [progs62c, List.mem_cons, List.mem_nil_iff, or_false] at he
  have a := tab62_89999_1000000_1_100_ok
  have b := tab62_24201_100000_3_100_ok
  have c := tab62_84999_1000000_3_200_ok
  have d := tab62_16801_100000_1_25_ok
  rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨a, b⟩
  all_goals exact ⟨c, d⟩

/-- `progs_ok`: every test of the list is `OK` -/
theorem progs_ok : ∀ t ∈ progs62, t.OK := by
  intro t ht
  obtain ⟨e, he, rfl⟩ := List.mem_map.mp ht
  obtain ⟨h1, h2⟩ := l10_tabs_ok e he
  exact prog62_ok_of_check (sq_sound _ sq55_ok) (tab_sound _ h1) (tab_sound _ h2) (progs62c_ok e he)

/-- `progs_all`: the steps `Q = 1 … 8` are all present -/
theorem progs_all : ∀ Q, 1 ≤ Q → Q ≤ 8 → ∃ t ∈ progs62, t.Q = Q := by
  intro Q h1 h8
  have key : ∀ e ∈ progs62c, decode62 e.1 ∈ progs62 := fun e he => List.mem_map.mpr ⟨e, he, rfl⟩
  interval_cases Q
  · exact ⟨_, key _ (List.getElem_mem (l := progs62c) (n := 0) (by decide)), rfl⟩
  · exact ⟨_, key _ (List.getElem_mem (l := progs62c) (n := 1) (by decide)), rfl⟩
  · exact ⟨_, key _ (List.getElem_mem (l := progs62c) (n := 2) (by decide)), rfl⟩
  · exact ⟨_, key _ (List.getElem_mem (l := progs62c) (n := 3) (by decide)), rfl⟩
  · exact ⟨_, key _ (List.getElem_mem (l := progs62c) (n := 4) (by decide)), rfl⟩
  · exact ⟨_, key _ (List.getElem_mem (l := progs62c) (n := 5) (by decide)), rfl⟩
  · exact ⟨_, key _ (List.getElem_mem (l := progs62c) (n := 6) (by decide)), rfl⟩
  · exact ⟨_, key _ (List.getElem_mem (l := progs62c) (n := 7) (by decide)), rfl⟩

end F12S.R9.P62
