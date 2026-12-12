import Mathlib
import NicenessConjectures.Basic

/-!
# KNice5.Classes: the roots of total length `w` (BLUEPRINT-V §5.1, departure V-D1)

Independent of `ladder`: Theorem F uses this module only.
-/

set_option linter.unusedVariables false

open Finset

namespace KNice5

/-- the least `n` with `b ^ p ≤ n ^ e` (`sInf ∅ = 0` never occurs for `b, e ≥ 1`) -/
noncomputable def croot (b p e : ℕ) : ℕ := sInf {n | b ^ p ≤ n ^ e}

theorem croot_spec {b p e : ℕ} (hb : 1 ≤ b) (he : 1 ≤ e) : b ^ p ≤ croot b p e ^ e := by
  have hne : ({n | b ^ p ≤ n ^ e} : Set ℕ).Nonempty :=
    ⟨b ^ p, by
      show b ^ p ≤ (b ^ p) ^ e
      calc b ^ p = (b ^ p) ^ 1 := (pow_one _).symm
        _ ≤ (b ^ p) ^ e := Nat.pow_le_pow_right (Nat.one_le_pow _ _ hb) he⟩
  exact Nat.sInf_mem hne

theorem lt_croot {b p e n : ℕ} (hn : n < croot b p e) : n ^ e < b ^ p := by
  have := Nat.notMem_of_lt_sInf hn
  simp only [Set.mem_setOf_eq, not_le] at this
  exact this

theorem croot_le {b p e n : ℕ} (hn : b ^ p ≤ n ^ e) : croot b p e ≤ n := Nat.sInf_le hn

/-- the length in base `b` through powers (his `len` is `(Nat.digits b x).length`) -/
theorem len_eq_iff {b x w : ℕ} (hb : 2 ≤ b) (hw : 1 ≤ w) :
    Niceness.len b x = w ↔ b ^ (w - 1) ≤ x ∧ x < b ^ w := by
  unfold Niceness.len
  constructor
  · intro h
    refine ⟨(Nat.lt_digits_length_iff (by omega) x).1 (by omega),
      (Nat.digits_length_le_iff (by omega) x).1 (by omega)⟩
  · rintro ⟨h1, h2⟩
    have a := (Nat.lt_digits_length_iff (b := b) (k := w - 1) (by omega) x).2 h1
    have c := (Nat.digits_length_le_iff (b := b) (k := w) (by omega) x).2 h2
    omega

/-- Theorem F (b): the total length is never `≡ 1 (mod 5)` -/
theorem len_sum_mod5 {b n : ℕ} (hb : 2 ≤ b) :
    (Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3)) % 5 ≠ 1 := by
  sorry

/-- the data of the class of roots of total length `w`: an interval `[N₁, N₁ + M)` on which
both lengths are constant -/
structure ClassData (b w N₁ M w₂ w₃ : ℕ) : Prop where
  hw : w₂ + w₃ = w
  mem : ∀ n, Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = w ↔ N₁ ≤ n ∧ n < N₁ + M
  l2 : ∀ t < M, Niceness.len b ((N₁ + t) ^ 2) = w₂
  l3 : ∀ t < M, Niceness.len b ((N₁ + t) ^ 3) = w₃
  r2 : ∀ t < M, (N₁ + t) ^ 2 < b ^ w₂
  r3 : ∀ t < M, (N₁ + t) ^ 3 < b ^ w₃
  hbM : b ≤ M
  hN1 : 1 ≤ N₁

/-- Lemma 1.1 (a) and the size `M ≥ b` (V-D1), for every `b ≥ 64` -/
theorem class_exists {b w : ℕ} (hb : 64 ≤ b) (h5 : w % 5 ≠ 1) (h7 : 7 ≤ w) :
    ∃ N₁ M w₂ w₃, ClassData b w N₁ M w₂ w₃ := by
  sorry

/-- the class with the size facts of PROOF Lemma 1.1 (b) -/
structure BigClass (b w N₁ M w₂ w₃ : ℕ) : Prop extends ClassData b w N₁ M w₂ w₃ where
  hN : N₁ ≤ M + 1
  s2 : b ^ w₂ ≤ b ^ 2 * M ^ 2
  s3 : b ^ w₃ ≤ b ^ 2 * M ^ 3
  h2b : 2 * b ≤ M
  hw2 : w ≤ 3 * w₂
  hw23 : w₂ ≤ w₃

/-- Lemma 1.1 (b) (V-D1), for `b ≥ 4096` and `w ≥ 15` -/
theorem class_big {b w : ℕ} (hb : 4096 ≤ b) (h5 : w % 5 ≠ 1) (h15 : 15 ≤ w) :
    ∃ N₁ M w₂ w₃, BigClass b w N₁ M w₂ w₃ := by
  sorry

/-- the class is unique: two `ClassData` for the same `w` have the same interval -/
theorem classData_unique {b w N₁ M w₂ w₃ N₁' M' w₂' w₃' : ℕ} (hb : 1 ≤ b)
    (C : ClassData b w N₁ M w₂ w₃) (C' : ClassData b w N₁' M' w₂' w₃') : N₁ = N₁' ∧ M = M' := by
  have hM := C.hbM
  have hM' := C'.hbM
  have a := (C'.mem N₁).1 ((C.mem N₁).2 ⟨le_rfl, by omega⟩)
  have a' := (C.mem N₁').1 ((C'.mem N₁').2 ⟨le_rfl, by omega⟩)
  have c := (C'.mem (N₁ + M - 1)).1 ((C.mem (N₁ + M - 1)).2 ⟨by omega, by omega⟩)
  have c' := (C.mem (N₁' + M' - 1)).1 ((C'.mem (N₁' + M' - 1)).2 ⟨by omega, by omega⟩)
  omega

end KNice5
