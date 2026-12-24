import R14Defs

/-!
# Round 14 design: two of the NEW statements proved as a test (`R14T1`)

DESIGNER'S TEST FILE (`F12S/DESIGN-ROUND14.md` Part 4), not a leg and not part of the round: it shows that
S2b `ret_prod14` and A0 `t41_ge` are provable as frozen. The builders may start from these proofs. Part of a
Lean check of the assembly of a written proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14.T1

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- S2b `ret_prod14`, by cases on the table -/
example {i a c : ℕ} (ha : Ret14 i a 1) (hc : Ret14 i c 0) : a = c := by
  obtain ⟨p, q, h1⟩ := ha
  obtain ⟨p', q', h2⟩ := hc
  simp only [R14K.ret, List.mem_cons, Prod.mk.injEq, List.mem_nil_iff, or_false] at h1 h2
  omega

/-- A0 `t41_ge`, by `omega` on the definitions -/
example {m : ℕ} (hm : 300000 ≤ m) : (4199 / 100000 : ℝ) * (m : ℝ) ≤ (T41 m : ℝ) := by
  have hE : E41 m = (84 * m + 1000 - 1) / 1000 := rfl
  have hT : T41 m = (E41 m - 5) / 2 := rfl
  have h : 4199 * m ≤ 100000 * T41 m := by omega
  have h' : (4199 : ℝ) * (m : ℝ) ≤ 100000 * (T41 m : ℝ) := by exact_mod_cast h
  linarith

end F12S.R14.T1
