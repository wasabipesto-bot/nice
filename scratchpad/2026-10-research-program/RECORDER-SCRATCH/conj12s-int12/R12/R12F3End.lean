import R12F1Rows
import R12C7Pairs
import R12K5End
import R12Local

/-!
# Round 12, leg L27 (F3 `end_row3`), builder 4

From `end_row3_skel` (`F12S/sketch/round12/R12Skel.lean`): F1b `end_tested`, C7 `pairs` (`Tab 9`), K5
`count_end` (`q = 5`). The closing arithmetic: `q·3y³ = mH + t` with `512 | m`, `q ∈ {1, 3, 7}`, `|t| ∈ {3, 9}`,
so `3y³ ≡ ±t/q (mod 512)`, one of the ten residues of `ends`.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

/-- `q·Y ≡ t (mod 512)` with `q ∈ {1, 3, 7}`, `|t| ∈ {3, 9}` puts `Y mod 512` in `ends` -/
theorem f3_res {Y t q : ℤ} (hq : q = 1 ∨ q = 3 ∨ q = 7) (ht : t = 3 ∨ t = -3 ∨ t = 9 ∨ t = -9)
    (h : (512 : ℤ) ∣ q * Y - t) : Y % 512 ∈ Lumen.NineDyadic.ends := by
  simp only [Lumen.NineDyadic.ends, List.mem_cons, List.mem_nil_iff, or_false]
  rcases hq with rfl | rfl | rfl <;> rcases ht with rfl | rfl | rfl | rfl <;> omega

/-- F3 `end_row3` (ND §6, the end test): an end of length `E` of `x = 3y` has `3y³ mod 512` in the list `ends`
(`±t/q`, `t ∈ {3, 9}`, `q ∈ {1, 3, 7}`); from F1b, C7 (`Tab 9`), K5 (`q = 5`) and `512 | m` -/
theorem end_row3 {i x y : ℕ} (hi58 : 58 ≤ i) (hrow : Row39 9 x y) (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) :
    (3 * (y : ℤ) ^ 3) % 512 ∈ Lumen.NineDyadic.ends := by
  obtain ⟨ε, A, lo, hi, hT⟩ := end_tested hi58 hrow hx1 hxm hend
  obtain ⟨q, H, t, hrel, hco, hmem⟩ := pairs hT (fun _ => ⟨rfl, rfl, rfl⟩)
  by_cases h5 : (q, t.natAbs) ∈ NonCube 9
  · exact (count_end hi58 hrow hx1 hxm hend hrel hco h5).elim
  · have hZ : Zrow 9 y = 3 * (y : ℤ) ^ 3 := by unfold Zrow; simp
    rw [hZ] at hrel
    have hm512 : (512 : ℤ) ∣ ((9 * 2 ^ i : ℕ) : ℤ) := by
      have : 2 ^ i = 2 ^ 9 * 2 ^ (i - 9) := by rw [← pow_add]; congr 1; omega
      exact ⟨9 * 2 ^ (i - 9), by rw [this]; push_cast; ring⟩
    obtain ⟨k, hk⟩ := hm512
    have h512 : (512 : ℤ) ∣ (q : ℤ) * (3 * (y : ℤ) ^ 3) - t := ⟨k * H, by rw [hrel, hk]; ring⟩
    have htN := Int.natAbs_eq t
    generalize hN : t.natAbs = N at hmem h5 htN
    simp [Tab, NonCube] at hmem h5
    have hqN : (q = 1 ∨ q = 3 ∨ q = 7) ∧ (N = 3 ∨ N = 9) := by omega
    apply f3_res (q := (q : ℤ)) (t := t) _ _ h512
    · rcases hqN.1 with h | h | h <;> rw [h] <;> norm_num
    · rcases hqN.2 with h | h <;> rw [h] at htN <;> push_cast at htN <;> omega

end F12S.R12
