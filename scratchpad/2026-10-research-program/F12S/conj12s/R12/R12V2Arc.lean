import R12V2T58p
import R12V2T58n
import R12V2T59p
import R12V2T59n
import R12V2T60p
import R12V2T60n
import R12V2T61p
import R12V2T61n
import R12V2T62p
import R12V2T62n
import R12V2T63p
import R12V2T63n

/-!
# Round 12, leg L23 (V2 `arc_all`), builder 4: the frozen statement (`R12V2Arc`)

ND §5, "Table": the 1,296 certificates for `58 ≤ i ≤ 63` (modules `R12V2T58p` … `R12V2T63n`, by `decide +kernel`)
and the period six of `ArcOK` in `i` (`R12V2Per`, `v2_step`).
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

/-- V2 `arc_all` (ND §5, "Table"): every shape has a certificate on both sides, for every `i ≥ 58` (the 1,296
cases `58 ≤ i ≤ 63` by evaluation, and the period six of `ArcOK` in `i`) -/
theorem arc_all {i q h : ℕ} {e side : ℤ} (hi58 : 58 ≤ i) (hsh : Shape39 q h e) (hside : side = 1 ∨ side = -1) :
    ∃ (κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool), ArcOK (9 * 2 ^ i) q h e side κ16 k₀ a₀ c₀ mv := by
  have hm := v2_shape_mem hsh
  have key : ∀ t i0 : ℕ, 58 ≤ i0 →
      (∃ (κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool), ArcOK (9 * 2 ^ i0) q h e side κ16 k₀ a₀ c₀ mv) →
      ∃ (κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool), ArcOK (9 * 2 ^ (i0 + 6 * t)) q h e side κ16 k₀ a₀ c₀ mv := by
    intro t
    induction t with
    | zero => intro i0 _ h0; simpa using h0
    | succ t ih =>
      intro i0 hi0 h0
      obtain ⟨κ, k, a, c, v, hh⟩ := ih i0 hi0 h0
      refine ⟨κ, k, a, c, v, ?_⟩
      rw [show i0 + 6 * (t + 1) = (i0 + 6 * t) + 6 by ring]
      exact (v2_step (by omega) hsh).mpr hh
  have hbase : ∀ i0 : ℕ, 58 ≤ i0 → i0 ≤ 63 →
      ∃ (κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool), ArcOK (9 * 2 ^ i0) q h e side κ16 k₀ a₀ c₀ mv := by
    intro i0 h1 h2
    interval_cases i0 <;> rcases hside with rfl | rfl
    · exact v2_pick v2_T58p v2_P58p hm
    · exact v2_pick v2_T58n v2_P58n hm
    · exact v2_pick v2_T59p v2_P59p hm
    · exact v2_pick v2_T59n v2_P59n hm
    · exact v2_pick v2_T60p v2_P60p hm
    · exact v2_pick v2_T60n v2_P60n hm
    · exact v2_pick v2_T61p v2_P61p hm
    · exact v2_pick v2_T61n v2_P61n hm
    · exact v2_pick v2_T62p v2_P62p hm
    · exact v2_pick v2_T62n v2_P62n hm
    · exact v2_pick v2_T63p v2_P63p hm
    · exact v2_pick v2_T63n v2_P63n hm
  have h := key ((i - 58) / 6) (58 + (i - 58) % 6) (by omega) (hbase _ (by omega) (by omega))
  rw [show 58 + (i - 58) % 6 + 6 * ((i - 58) / 6) = i by omega] at h
  exact h

end F12S.R12
