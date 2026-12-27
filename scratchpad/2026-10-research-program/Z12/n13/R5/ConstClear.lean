import SparseAll
import Family

/-!
# N13-R5 (ours): the clearing for bases whose whole components are above a constant

Adapter between the contributed `Lumen.LinearGuard.Cleared` and the package's `Cleared`, the
constant supply of `ClearedCuts`, and the field `bridge` of `Sites Φ` for every family whose
least whole component grows (`bridge_field_grow`). Text of the pilot `R5Pilot.lean`.
-/
noncomputable section

namespace Niceness.SparseWork
open Finset Real Audit Audit.Joint

/-- Lumen's reduced representative is a point of the package's coprime spectrum. -/
theorem cleared_of_lumen {p : Params} {b a : ℕ}
    (h : Lumen.LinearGuard.Cleared b a (height p b)) : Cleared p b a := by
  intro q hq hqH r
  obtain ⟨j, t, z, hjt, htH, hc, hb, e⟩ := Lumen.LinearGuard.spectrum h hq hqH r
  refine ⟨freq (j, t), Finset.mem_image.mpr ⟨(j, t), ?_, rfl⟩, z, ?_⟩
  · simp only [fractions, Finset.mem_filter, Finset.mem_product, Finset.mem_range]
    exact ⟨⟨by omega, by omega⟩, hjt, hc, hb⟩
  · rw [e]; rfl

/-- The contribution's local guard and height are the package's. -/
theorem lumen_guard (p : Params) (b : ℕ) : Lumen.LinearGuard.guard p.η b = guard p b := rfl

theorem lumen_height (p : Params) (b : ℕ) : Lumen.LinearGuard.height p.C₀ b = height p b := rfl

/-- The constant alternative: every component at least e^(4C₀/η) clears every cut of the window. -/
theorem clearedCuts_const {p : Params} {b : ℕ} (hC : p.C₀ = rate) (h0 : 0 < p.η)
    (hη : p.η ≤ 1/20) (hb : b ≠ 0) (hs : 20 ≤ p.η*b)
    (hK : ∀ q : ℕ, q.Prime → q ∣ b →
      Real.exp (4*p.C₀/p.η) ≤ ((q^b.factorization q : ℕ) : ℝ)) :
    ClearedCuts p b := by
  intro w hw
  have hC0 : (0:ℝ) ≤ p.C₀ := by rw [hC]; unfold rate; norm_num
  apply cleared_of_lumen
  rw [← lumen_height, ← lumen_guard]
  exact Lumen.LinearGuard.clear hb (fun q hq hqb =>
    Lumen.LinearGuard.constant hC0 h0 hη hs (by rw [lumen_guard]; exact hw) (hK q hq hqb))

/-- Wiring (1): the field `bridge` of `Sites Φ` for a family whose least whole component grows. -/
theorem bridge_field_grow {Φ : BaseFamily}
    (hg : ∀ K : ℕ, ∃ N : ℕ, ∀ b ∈ Φ, N ≤ b → ∀ q ∈ b.primeFactors, K ≤ q ^ b.factorization q) :
    ∀ p : Params, p.C₀ = rate → 0 < p.η → p.η ≤ 1/20 → BridgeInput Φ p (density p) := by
  refine bridge_field_of (fun p hC h0 hη => ?_)
  have hC0 : (0:ℝ) ≤ p.C₀ := by rw [hC]; unfold rate; norm_num
  have hgr : Lumen.LinearGuard.grows (fun b => b ∈ Φ) := by
    intro K
    obtain ⟨N, hN⟩ := hg K
    exact ⟨N + 1, fun b hb hf q hq hqb =>
      hN b hf (by omega) q (Nat.mem_primeFactors.mpr ⟨hq, hqb, by omega⟩)⟩
  obtain ⟨N, hN⟩ := Lumen.LinearGuard.inputs (fun b => b ∈ Φ) hgr hC0 h0 hη
  exact ⟨N, fun b hf hb w hw => cleared_of_lumen ((hN b hb hf).2.1 w hw)⟩

end Niceness.SparseWork
