import F6P.Probe
open Niceness F6P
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
