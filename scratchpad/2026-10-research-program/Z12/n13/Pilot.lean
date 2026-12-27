import MiddleBand
/-! N13 pilot check (ours; names only): the new declarations, their axioms, and the mechanics of the
family structure that the threading relies on. -/
open Niceness
#check @Niceness.BaseFamily
#check @Niceness.Audit.Core.normalize_of
#check @Niceness.Audit.Core.band_of
#check @Niceness.Audit.Core.BandSite
#print axioms Niceness.Audit.Core.band_of
#print axioms Niceness.Audit.Core.bandSite_primePowBase
#print axioms Niceness.primePowBase

/-- A statement quantified over a family, in the shape of the package's definitions. -/
def Shape (Φ : BaseFamily) : Prop := ∃ N : ℕ, ∀ b ∈ Φ, N ≤ b → ∀ [NeZero b], 2 ≤ b

/-- It holds for every family, from the structure's fields alone. -/
example (Φ : BaseFamily) : Shape Φ := ⟨0, fun _ hb _ => BaseFamily.two_le hb⟩

/-- At the prime powers a lemma stated over the SET takes a membership in the STRUCTURE unchanged. -/
example : Shape primePowBase := ⟨0, fun _ hb _ => Niceness.Audit.Joint.family_two_le hb⟩

/-- Regression direction: a theorem over the structure IS the theorem over the set (no rewriting). -/
example (Q : ℕ → Prop) (h : ∃ B : ℕ, ∀ b ∈ primePowBase, B ≤ b → Q b) :
    ∃ B : ℕ, ∀ b ∈ primePowFamily, B ≤ b → Q b := h

/-- The field for the middle place is provided by the prime powers. -/
example : Niceness.Audit.Core.BandSite primePowBase := Niceness.Audit.Core.bandSite_primePowBase

/-- A family that is not made of prime powers is a legitimate argument (bases 2 mod 8, not 1 mod 5). -/
def evens : BaseFamily where
  carrier := {b | b % 8 = 2 ∧ b % 5 ≠ 1 ∧ 8 ≤ b}
  mod_four := fun b hb => by
    obtain ⟨h, _, _⟩ := hb
    omega
  mod_five := fun b hb => by
    obtain ⟨_, h, _⟩ := hb
    exact h
  eight_le := fun b hb => by
    obtain ⟨_, _, h⟩ := hb
    exact h

/-- ... and the generalised lemma applies to it (no prime-power fact anywhere). -/
example {b M D : ℕ} {x : ℝ} (hf : b ∈ evens) (hb : 512 ≤ b) (dp : 0 < D) (hd : 100*D ≤ b) (hp : 0 < M)
    (hx : 0 < x) (hm : 20*D*x ≤ Real.log M) (hl : 3*Real.log b ≤ x*b) : True := by
  have := Niceness.Audit.Core.normalize_of hf hb dp hd hp hx hm hl
  trivial
