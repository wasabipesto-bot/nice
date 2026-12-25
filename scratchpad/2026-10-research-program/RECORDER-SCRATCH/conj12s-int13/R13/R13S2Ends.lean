import R13S1Lab
import R12G1Seg

/-!
# Round 13, leg S2: `ends_sound` (`R13S2Ends`)

Part of `F12S/conj12s/`, a Lean check of the assembly of a written proof from named hypotheses; it is NOT a Lean
proof of conjecture 12. Design: `F12S/DESIGN-ROUND13.md`, leg S2 (NB §4, "Verifying the labels").

A witness of `findHi`/`findLo` is a cube position and a square address of round 12's window (`seg_high`:
positions `2 … E − 5`, addresses `1 … E − 4`; `seg_low`: positions `−E … −1`, addresses `3 … E − 2`) with equal
labels, against `Seg.disjoint`; an entry accepted by `excOK` is two cube positions with equal labels, against
`Seg.cinj`. Nothing about `invM`, `lcg` or the proposed address is used. Helpers carry the prefix `s2_`.
-/

namespace F12S.R13

open Lumen.Address F12S F12S.R12

/-- the checker's `E` is the package's `E39` -/
theorem s2_E (m : ℕ) : R13K.E m = E39 m := by
  rw [s0_E]
  unfold E39 cdiv
  have h : 111 * m + 1250 - 1 = 111 * m + 1249 := by omega
  rw [h]

theorem s2_cond_or {c r : Bool} (h : cond c true r = true) : c = true ∨ r = true := by
  cases c <;> simp_all

/-- a success of `findHi` is a cube position `2 ≤ k ≤ E − 5` and an address `1 ≤ a ≤ E − 4` with equal labels -/
theorem s2_findHi {m x E B s g M iv : ℕ} (hE : 8 ≤ E) :
    ∀ fuel seed, R13K.findHi m x E B s g M iv fuel seed = true →
      ∃ k a : ℕ, 2 ≤ k ∧ k + 5 ≤ E ∧ 1 ≤ a ∧ a + 4 ≤ E ∧ R13K.labS m x a = R13K.labC m x k := by
  intro fuel
  induction fuel with
  | zero =>
    intro seed h
    rw [s0_findHi_zero] at h
    exact absurd h (by decide)
  | succ n ih =>
    intro seed h
    rw [s0_findHi_succ] at h
    rcases s2_cond_or h with h | h
    · simp only [Bool.and_eq_true, Nat.ble_eq, Nat.beq_eq] at h
      obtain ⟨h1, h2, h3⟩ := h
      have hr : R13K.lcg seed % (E - 6) < E - 6 := Nat.mod_lt _ (by omega)
      exact ⟨_, _, by omega, by omega, h1, h2, h3⟩
    · exact ih _ h

/-- a success of `findLo` is a cube position `−n`, `1 ≤ n ≤ E`, and an address `3 ≤ a ≤ E − 2` with equal
labels -/
theorem s2_findLo {m x E B s g M iv : ℕ} (hE : 8 ≤ E) :
    ∀ fuel seed, R13K.findLo m x E B s g M iv fuel seed = true →
      ∃ n a : ℕ, 1 ≤ n ∧ n ≤ E ∧ 3 ≤ a ∧ a + 2 ≤ E ∧ R13K.labSn m x a = R13K.labCn m x n := by
  intro fuel
  induction fuel with
  | zero =>
    intro seed h
    rw [s0_findLo_zero] at h
    exact absurd h (by decide)
  | succ n ih =>
    intro seed h
    rw [s0_findLo_succ] at h
    rcases s2_cond_or h with h | h
    · simp only [Bool.and_eq_true, Nat.ble_eq, Nat.beq_eq] at h
      obtain ⟨h1, h2, h3⟩ := h
      have hr : R13K.lcg seed % E < E := Nat.mod_lt _ (by omega)
      exact ⟨_, _, by omega, by omega, h1, h2, h3⟩
    · exact ih _ h

/-- an entry accepted by `excOK` on the high side: two cube positions `2 ≤ p < q ≤ E − 5` with equal labels -/
theorem s2_excOK_hi {m x E : ℕ} : ∀ L : List (ℕ × ℕ × ℕ × ℕ), R13K.excOK m x E 1 L = true →
    ∃ p q : ℕ, p < q ∧ 2 ≤ p ∧ q + 5 ≤ E ∧ R13K.labC m x p = R13K.labC m x q
  | [], h => by
    rw [s0_excOK_nil] at h
    exact absurd h (by decide)
  | (x', sd, p, q) :: rest, h => by
    rw [s0_excOK_cons, show Nat.beq 1 1 = true from rfl, Bool.cond_true] at h
    simp only [Bool.or_eq_true, Bool.and_eq_true, Nat.beq_eq, Nat.blt_eq, Nat.ble_eq] at h
    rcases h with ⟨-, -, hpq, hp, hq, hl⟩ | h
    · exact ⟨p, q, hpq, hp, hq, hl⟩
    · exact s2_excOK_hi rest h

/-- an entry accepted by `excOK` on the low side: two cube positions `−p`, `−q`, `1 ≤ p < q ≤ E`, with equal
labels -/
theorem s2_excOK_lo {m x E : ℕ} : ∀ L : List (ℕ × ℕ × ℕ × ℕ), R13K.excOK m x E 0 L = true →
    ∃ p q : ℕ, p < q ∧ 1 ≤ p ∧ q ≤ E ∧ R13K.labCn m x p = R13K.labCn m x q
  | [], h => by
    rw [s0_excOK_nil] at h
    exact absurd h (by decide)
  | (x', sd, p, q) :: rest, h => by
    rw [s0_excOK_cons, show Nat.beq 0 1 = false from rfl, Bool.cond_false] at h
    simp only [Bool.or_eq_true, Bool.and_eq_true, Nat.beq_eq, Nat.blt_eq, Nat.ble_eq] at h
    rcases h with ⟨-, -, hpq, hp, hq, hl⟩ | h
    · exact ⟨p, q, hpq, hp, hq, hl⟩
    · exact s2_excOK_lo rest h

/-- S2 `ends_sound` (NB §4, "Verifying the labels"): a digit that passes `endsOK` has no end of length `E`.
From S1 and round 12's `seg_high`, `seg_low` (a cube position and a square address of the window with equal
labels contradict `Seg.disjoint`; two cube positions with equal labels contradict `Seg.cinj`). `8 ≤ E` is
needed (the positions are `2 + · % (E − 6)`) -/
theorem ends_sound {i m x : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hE : 8 ≤ E39 m)
    (h : R13K.endsOK i m x = true) : ¬ KGe (m + 1) x (E39 m) ∧ ¬ JGe (m + 1) x (E39 m) := by
  have hm0 : 0 < m := by omega
  rw [s0_endsOK] at h
  simp only [Bool.and_eq_true, Bool.or_eq_true] at h
  rw [s2_E] at h
  obtain ⟨hhi, hlo⟩ := h
  refine ⟨fun hK => ?_, fun hJ => ?_⟩
  · have S := seg_high hm hx1 hxm hE hK
    rcases hhi with hf | he
    · obtain ⟨k, a, hk2, hkE, ha1, haE, hl⟩ := s2_findHi hE _ _ hf
      apply S.disjoint (a : ℤ) (k : ℤ) (by omega) (by omega) (by omega) (by omega)
      rw [← labC_sound hm0, ← labS_sound hm0, hl]
    · obtain ⟨p, q, hpq, hp, hq, hl⟩ := s2_excOK_hi _ he
      have hc := S.cinj (p : ℤ) (q : ℤ) (by omega) (by omega) (by omega) (by omega)
        (by rw [← labC_sound hm0, ← labC_sound hm0, hl])
      omega
  · have S := seg_low hm hx1 hxm hJ
    rcases hlo with hf | he
    · obtain ⟨n, a, hn1, hnE, ha3, haE, hl⟩ := s2_findLo hE _ _ hf
      apply S.disjoint (a : ℤ) (-(n : ℤ)) (by omega) (by omega) (by omega) (by omega)
      rw [← labCn_sound hm0, ← labSn_sound hm0 x a (by omega), hl]
    · obtain ⟨p, q, hpq, hp, hq, hl⟩ := s2_excOK_lo _ he
      have hc := S.cinj (-(p : ℤ)) (-(q : ℤ)) (by omega) (by omega) (by omega) (by omega)
        (by rw [← labCn_sound hm0, ← labCn_sound hm0, hl])
      omega

end F12S.R13
