import R6Complete69
/-! builder D: syntax test of the M3 closing steps (not a deliverable) -/
example (P : ℕ → Prop) (h0 : P 0) (h1 : P 1) (h2 : P 2) : ∀ x ∈ [0, 1, 2], P x := by
  simp only [List.forall_mem_cons, List.not_mem_nil, IsEmpty.forall_iff, implies_true, and_true]
  exact ⟨h0, h1, h2⟩
open F12S.R6.C69 in
example : completeOK [] = false := by decide +kernel
