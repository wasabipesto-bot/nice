import F6R.Main
import F6X.Main

/-!
# F6P.Probe: the kill test of `ASSESS/C6-PROGRAM.md` §4.
A two-instruction program `[const 0 (F6A.root 35), halt]` and its run on `[2^35]`, with the root's property from
`F6X.conj6_constructive_29`. If this elaborates quickly, no step evaluates the constant (`F6A.root 35` has about
2.4·10¹¹ bits). Not used by the main theorem.
-/

namespace F6P

open Niceness

/-- a `const 0 v` followed by `halt`: one step, then the machine stops -/
theorem probe_const_halt (p : RAM.Program) (o : ℕ) (m : ℕ → ℕ) (v : ℕ)
    (h0 : p[o]? = some (.const 0 v)) (h1 : p[o + 1]? = some .halt) :
    RAM.RunsTo p ⟨o, m⟩ ⟨o + 1, Function.update m 0 v⟩ (1 + RAM.bits v) := by
  have hs : RAM.step p ⟨o, m⟩ = some (⟨o + 1, Function.update m 0 v⟩, 1 + RAM.bits v) := by
    simp only [RAM.step, h0]
  have hh : RAM.step p ⟨o + 1, Function.update m 0 v⟩ = none := by
    simp only [RAM.step, h1]
  have := RAM.RunsTo.next _ _ _ _ 0 hs (RAM.RunsTo.done _ hh)
  simpa using this

noncomputable def probeProg : RAM.Program := [.const 0 (F6A.root 35), .halt]

theorem probe_run :
    RAM.RunsTo probeProg (RAM.initState [2 ^ 35])
      ⟨0 + 1, Function.update (RAM.initState [2 ^ 35]).mem 0 (F6A.root 35)⟩ (1 + RAM.bits (F6A.root 35)) :=
  probe_const_halt probeProg 0 (RAM.initState [2 ^ 35]).mem (F6A.root 35) rfl rfl

/-- the property of the probe's output, for a variable exponent (stated at a literal it would make the elaborator
unfold `2 ^ 35`; instantiated below instead) -/
theorem probe_post_gen (k : ℕ)
    (hp : F6A.root k ∈ I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * distinctLetters (2 ^ k) (F6A.root k)) :
    (fun t : RAM.State => t.mem 0 ∈ I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * distinctLetters (2 ^ k) (t.mem 0))
      ⟨0 + 1, Function.update (RAM.initState [2 ^ k]).mem 0 (F6A.root k)⟩ := by
  simp only [Function.update_self]
  exact hp

theorem probe_post :
    RAM.RunsWithin probeProg [2 ^ 35] ((1 + RAM.bits (F6A.root 35) : ℕ) : ℝ)
      (fun t => t.mem 0 ∈ I (2 ^ 35) ∧ 3 * 2 ^ 35 ≤ 4 * distinctLetters (2 ^ 35) (t.mem 0)) :=
  ⟨_, _, probe_run, probe_post_gen 35 (F6X.conj6_constructive_29 35 (by norm_num) (by decide)), le_refl _⟩

end F6P
